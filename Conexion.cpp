#include "Conexion.h"

Conexion::Conexion()
{
    hEnv = NULL;
    hDbc = NULL;
}

bool Conexion::conectar()
{
    SQLRETURN resultado;

    resultado = SQLAllocHandle(
        SQL_HANDLE_ENV,
        SQL_NULL_HANDLE,
        &hEnv);

    if (resultado != SQL_SUCCESS)
        return false;

    SQLSetEnvAttr(
        hEnv,
        SQL_ATTR_ODBC_VERSION,
        (void*)SQL_OV_ODBC3,
        0);

    SQLAllocHandle(
        SQL_HANDLE_DBC,
        hEnv,
        &hDbc);

    SQLCHAR cadenaConexion[] =
        "DRIVER={SQL Server};"
        "SERVER=localhost;"
        "DATABASE=UNI;"
        "Trusted_Connection=yes;";

    resultado = SQLDriverConnect(
        hDbc,
        NULL,
        cadenaConexion,
        SQL_NTS,
        NULL,
        0,
        NULL,
        SQL_DRIVER_COMPLETE);

    if (resultado == SQL_SUCCESS ||
        resultado == SQL_SUCCESS_WITH_INFO)
    {
        std::cout << "\n=====================================\n";
        std::cout << " CONEXION EXITOSA A SQL SERVER\n";
        std::cout << " Base de Datos: UNI\n";
        std::cout << "=====================================\n\n";

        return true;
    }

    std::cout << "No fue posible establecer la conexion.\n";

    return false;
}

void Conexion::desconectar()
{
    SQLDisconnect(hDbc);

    SQLFreeHandle(SQL_HANDLE_DBC, hDbc);

    SQLFreeHandle(SQL_HANDLE_ENV, hEnv);

    std::cout << "\nConexion finalizada correctamente.\n";
}