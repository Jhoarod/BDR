import pandas as pd
import mysql.connector
import time

# Configuración de la BD
DB_CONFIG = {
    "host": "db",         
    "user": "root",
    "password": "admin",
    "database": "Municipiosydepartamentos"
}

CSV_PATH = "/data/municipios (4).csv"


def main():
    # Leer CSV correctamente
    df = pd.read_csv(CSV_PATH, encoding="utf-8-sig", dtype=str)
    print(f"CSV cargado con {len(df)} filas")
    print("Columnas leídas:", df.columns.tolist())

    # Limpiar espacios y eliminar filas vacías críticas
    df["REGION"] = df["REGION"].str.strip()
    df["CÓDIGO DANE DEL DEPARTAMENTO"] = df["CÓDIGO DANE DEL DEPARTAMENTO"].str.strip()
    df["DEPARTAMENTO"] = df["DEPARTAMENTO"].str.strip()
    df["CÓDIGO DANE DEL MUNICIPIO"] = df["CÓDIGO DANE DEL MUNICIPIO"].str.strip()
    df["MUNICIPIO"] = df["MUNICIPIO"].str.strip()
    df = df.dropna(subset=["REGION", "CÓDIGO DANE DEL DEPARTAMENTO", "DEPARTAMENTO",
                           "CÓDIGO DANE DEL MUNICIPIO", "MUNICIPIO"])

    # Retry para esperar a que la BD esté lista
    conn = None
    for i in range(10):
        try:
            conn = mysql.connector.connect(**DB_CONFIG)
            print("Conectado a la BD")
            break
        except Exception as e:
            print(f"Intento {i+1}: esperando a la BD... ({e})")
            time.sleep(5)

    if conn is None:
        raise Exception("No se pudo conectar a la BD después de varios intentos")

    cur = conn.cursor()

    #  Insertar Regiones
    regiones = df["REGION"].dropna().unique()
    for region in regiones:
        cur.execute("""
            INSERT INTO Regiones (nombre) VALUES (%s)
            ON DUPLICATE KEY UPDATE nombre=VALUES(nombre)
        """, (region,))
    conn.commit()

    # Obtener IDs de regiones
    cur.execute("SELECT id, nombre FROM Regiones")
    region_map = {nombre: id for id, nombre in cur.fetchall()}

    #  Insertar Departamentos
    departamentos = df[["CÓDIGO DANE DEL DEPARTAMENTO", "DEPARTAMENTO", "REGION"]].drop_duplicates()
    for _, row in departamentos.iterrows():
        id_region = region_map[row["REGION"]]
        cur.execute("""
            INSERT INTO Departamentos (codigo, nombre, id_region)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE nombre=VALUES(nombre), id_region=VALUES(id_region)
        """, (row["CÓDIGO DANE DEL DEPARTAMENTO"], row["DEPARTAMENTO"], id_region))
    conn.commit()

    # Insertar Municipios
    for _, row in df.iterrows():
        cur.execute("""
            INSERT INTO Municipios (codigo, nombre, cod_departamento)
            VALUES (%s, %s, %s)
            ON DUPLICATE KEY UPDATE nombre=VALUES(nombre)
        """, (row["CÓDIGO DANE DEL MUNICIPIO"], row["MUNICIPIO"], row["CÓDIGO DANE DEL DEPARTAMENTO"]))

    conn.commit()
    cur.close()
    conn.close()
    print("Datos insertados correctamente en Regiones, Departamentos y Municipios")


if __name__ == "__main__":
    main()
