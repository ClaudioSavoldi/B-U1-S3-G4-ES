
using Microsoft.AspNetCore.Connections.Features;
using Microsoft.Data.SqlClient;
using B_U1_S3_G4_ES.Helpers.Enums;
using B_U1_S3_G4_ES.Models;
using System.Data;

namespace B_U1_S3_G4_ES.Helpers

{
    public class DbHelper
    {
        private const string _masterConnectionString = "Server=DESKTOP-LGN2PEU\\SQLEXPRESS;User Id=sa;Password=SA;Database=master;TrustServerCertificate=True;Trusted_Connection=True";

        private const string _shopConnectionString = "Server=DESKTOP-LGN2PEU\\SQLEXPRESS;User Id=SA;Password=sa;Database=ArchivioImpiegati;TrustServerCertificate=True;Trusted_Connection=True";


        public static void InitializeDb()
        {
            CreateDb();
            CreateImpiegatiTable();
            CreateImpiegoTable();
        }



        private static void CreateDb()
        {
            using var connection = new SqlConnection(_masterConnectionString);

            connection.Open();



            var commandText = """
                CREATE DATABASE ArchivioImpiegati;
                """;

            var command = connection.CreateCommand();

            command.CommandText = commandText;


            try
            {
                command.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                if (ex.Number == (int)ECodiciDb.TabellaEsistente)
                {
                    Console.WriteLine("La tabella è già stata creata.");
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                Environment.Exit(1);
            }
        }

        private static void CreateImpiegatiTable()
        {
            using var connection = new SqlConnection(_shopConnectionString);

            connection.Open();

            var commandText = """
                CREATE TABLE Impiegati (
                    IDImpiegato int IDENTITY(1,1) PRIMARY KEY,
                    Cognome NVARCHAR(25) NOT NULL,
                    Nome NVARCHAR(25) NOT NULL,
                    CodiceFiscale NVARCHAR(16) NOT NULL,
                    Eta int NOT NULL,
                    Reddito DECIMAL(6,2),
                    Detrazione Bit
                );
                """;

            var command = connection.CreateCommand();

            command.CommandText = commandText;

            try
            {
                command.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                if (ex.Number == (int)ECodiciDb.DatabaseEsistente)
                {
                    Console.WriteLine("Il database è già stato creato.");
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                Environment.Exit(1);
            }


        }
        private static void CreateImpiegoTable()
        {
            using var connection = new SqlConnection(_shopConnectionString);

            connection.Open();

            var commandText = """
                CREATE TABLE Impiego (
                   IDImpiego int IDENTITY(1,1) PRIMARY KEY,
                   Tipo NVARCHAR(25) NOT NULL,
                   Assunzione  DateTime NOT NULL,   
                   IDImpiegato INT NOT NULL,
                   FOREIGN KEY (IDImpiegato) REFERENCES Impiegati(IDImpiegato)
                );
                """;

            var command = connection.CreateCommand();

            command.CommandText = commandText;

            try
            {
                command.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                if (ex.Number == (int)ECodiciDb.DatabaseEsistente)
                {
                    Console.WriteLine("Il database è già stato creato.");
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                Environment.Exit(1);
            }
        }


    }
}


