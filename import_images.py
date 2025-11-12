import mysql.connector
import os
import requests
import shutil
from urllib.parse import quote_plus

# --- CONFIGURACIÓN DE LA BASE DE DATOS ---
# Por favor, reemplaza estos valores con los de tu conexión a la base de datos.
DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3307,
    'user': 'telitorrhh',
    'password': 'telitorrhh',
    'database': 'TelitoRRHH'
}

# --- CONFIGURACIÓN DE RUTAS ---
# Directorio donde se guardarán las imágenes.
IMAGE_DIR = "telitorrhh_images"

def download_image(url, path):
    """Descarga una imagen desde una URL y la guarda en la ruta especificada."""
    try:
        response = requests.get(url, stream=True)
        response.raise_for_status()
        with open(path, 'wb') as file:
            shutil.copyfileobj(response.raw, file)
        print(f"Imagen descargada y guardada en: {path}")
        return True
    except requests.exceptions.RequestException as e:
        print(f"Error al descargar la imagen desde {url}: {e}")
        return False

def get_user_image_url(gender):
    """Devuelve una URL de imagen de randomuser.me basada en el género."""
    gender_param = ""
    if gender == 'M':
        gender_param = "male"
    elif gender == 'F':
        gender_param = "female"
    
    max_attempts = 3
    attempt = 0
    while attempt < max_attempts:
        try:
            response = requests.get(f"https://randomuser.me/api/?gender={gender_param}")
            response.raise_for_status()
            data = response.json()
            if data['results']:
                return data['results'][0]['picture']['large']
            else:
                attempt += 1
                print(f"Intento {attempt} para género {gender}: No se obtuvo resultado. Reintentando...")
        except requests.exceptions.RequestException as e:
            attempt += 1
            print(f"Error al obtener imagen de randomuser.me para género {gender} (intento {attempt}): {e}")
    
    # Si llegamos aquí, es que después de 3 intentos no funcionó.
    print(f"ADVERTENCIA: No se pudo obtener imagen para género {gender} después de {max_attempts} intentos. Usando imagen por defecto.")
    # Podemos devolver una imagen por defecto, por ejemplo, una imagen genérica de perfil.
    return "https://via.placeholder.com/400?text=Sin+Imagen"

def get_company_image_url(name):
    """Devuelve una URL de imagen de ui-avatars.com para una empresa."""
    encoded_name = quote_plus(name)
    return f"https://ui-avatars.com/api/?name={encoded_name}&background=random&size=400"

def convert_to_binary_data(filename):
    """Lee un archivo y lo convierte en datos binarios para guardarlo en la BD."""
    try:
        with open(filename, 'rb') as file:
            return file.read()
    except FileNotFoundError:
        print(f"ADVERTENCIA: No se encontró el archivo: {filename}")
        return None

def main():
    """
    Descarga avatares para usuarios y empresas y luego los actualiza en la base de datos.
    """
    try:
        import requests
    except ImportError:
        print("Error: La librería 'requests' no está instalada. Por favor, instálala con: pip install requests")
        return

    if not os.path.exists(IMAGE_DIR):
        print(f"El directorio de imágenes no existe. Creando: {IMAGE_DIR}")
        os.makedirs(IMAGE_DIR)

    connection = None
    try:
        connection = mysql.connector.connect(**DB_CONFIG)
        cursor = connection.cursor(dictionary=True)
        print("Conexión a la base de datos exitosa.")

        # --- 1. Descargar y actualizar fotos de perfil de Usuarios ---
        print("\n--- Procesando fotos de perfil de usuarios ---")
        cursor.execute("SELECT Usuarioid, Genero FROM Usuarios")
        users = cursor.fetchall()

        for user in users:
            user_id = user['Usuarioid']
            gender = user['Genero']
            
            image_url = get_user_image_url(gender)
            if image_url:
                profile_pic_path = os.path.join(IMAGE_DIR, f"usuario_perfil_{user_id}.jpg")
                
                print(f"Procesando Usuarioid: {user_id} (Género: {gender})")
                if download_image(image_url, profile_pic_path):
                    binary_photo = convert_to_binary_data(profile_pic_path)
                    if binary_photo:
                        sql = "UPDATE Usuarios SET FotoPerfil = %s WHERE Usuarioid = %s"
                        cursor.execute(sql, (binary_photo, user_id))
                        print(f"-> Foto de perfil actualizada en la BD para Usuarioid: {user_id}")
            else:
                print(f"ADVERTENCIA: No se pudo obtener URL de imagen para Usuarioid: {user_id} (Género: {gender}). Saltando.")


        # --- 2. Importar logos de Empresas desde directorio local ---
        print("\n--- Procesando logos de empresas ---")
        cursor.execute("SELECT Empresaid FROM Empresas")
        companies = cursor.fetchall()

        for company in companies:
            company_id = company['Empresaid']
            logo_path = os.path.join(IMAGE_DIR, f"empresa_{company_id}.png")
            
            if os.path.exists(logo_path):
                print(f"Procesando logo para Empresaid: {company_id}")
                binary_logo = convert_to_binary_data(logo_path)
                if binary_logo:
                    sql = "UPDATE Empresas SET FotodeEmpresa = %s WHERE Empresaid = %s"
                    try:
                        cursor.execute(sql, (binary_logo, company_id))
                        print(f"-> Logo actualizado en la BD para Empresaid: {company_id}")
                    except mysql.connector.Error as err:
                        print(f"ERROR: No se pudo actualizar el logo para Empresaid {company_id}. Detalles: {err}")
            else:
                print(f"ADVERTENCIA: No se encontró logo para Empresaid: {company_id} en {logo_path}. Saltando.")

        connection.commit()
        print("\n¡Proceso completado! Cambios guardados en la base de datos.")

    except mysql.connector.Error as err:
        print(f"Error al conectar o interactuar con la base de datos: {err}")
        if "Access denied" in str(err):
            print("Por favor, verifica que las credenciales en DB_CONFIG (host, user, password, database) son correctas.")

    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("Conexión a la base de datos cerrada.")

if __name__ == '__main__':
    print("Iniciando script para descargar e importar avatares a la base de datos...")
    print("Asegúrate de haber instalado las librerías necesarias: pip install mysql-connector-python requests")
    main()
