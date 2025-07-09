using System;
using System.Collections.Generic;
using System.Data;
using Microsoft.Data.SqlClient;
using System.Text;

namespace SageHRMIS.DatabaseConnector
{
    /// <summary>
    /// Database connector for SageHRMIS integration
    /// </summary>
    public class DatabaseConnector
    {
        private readonly string _connectionString;
        private const int CONNECTION_TIMEOUT = 30;
        private const int COMMAND_TIMEOUT = 60;

        /// <summary>
        /// Initialize the database connector with server details
        /// </summary>
        /// <param name="server">Database server IP/name</param>
        /// <param name="database">Database name</param>
        /// <param name="username">Database username</param>
        /// <param name="password">Database password</param>
        /// <param name="useIntegratedSecurity">Use Windows Authentication if true</param>
        public DatabaseConnector(string server, string database, string username = "", string password = "", bool useIntegratedSecurity = false)
        {
            var builder = new SqlConnectionStringBuilder
            {
                DataSource = server,
                InitialCatalog = database,
                ConnectTimeout = CONNECTION_TIMEOUT,
                CommandTimeout = COMMAND_TIMEOUT,
                TrustServerCertificate = true
            };

            if (useIntegratedSecurity)
            {
                builder.IntegratedSecurity = true;
            }
            else
            {
                builder.UserID = username;
                builder.Password = password;
            }

            _connectionString = builder.ConnectionString;
        }

        /// <summary>
        /// Test database connection
        /// </summary>
        /// <returns>True if connection successful, false otherwise</returns>
        public bool TestConnection()
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    return connection.State == ConnectionState.Open;
                }
            }
            catch (Exception)
            {
                return false;
            }
        }

        /// <summary>
        /// Get connection status and database information
        /// </summary>
        /// <returns>Connection status message</returns>
        public string GetConnectionInfo()
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    var serverVersion = connection.ServerVersion;
                    var database = connection.Database;
                    return $"Connected to {database} on {connection.DataSource}. Server Version: {serverVersion}";
                }
            }
            catch (Exception ex)
            {
                return $"Connection failed: {ex.Message}";
            }
        }

        /// <summary>
        /// Insert payroll data into SageHRMIS database
        /// </summary>
        /// <param name="payrollData">Payroll data to insert</param>
        /// <returns>True if successful, false otherwise</returns>
        public bool InsertPayrollData(PayrollData payrollData)
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    var sql = @"
                        INSERT INTO PayrollIntegration 
                        (Identifier, AccountNumber, Amount, Payee, PayrollPeriod, Description, TransactionType, Department, CostCenter, CreatedDate)
                        VALUES 
                        (@Identifier, @AccountNumber, @Amount, @Payee, @PayrollPeriod, @Description, @TransactionType, @Department, @CostCenter, @CreatedDate)";

                    using (var command = new SqlCommand(sql, connection))
                    {
                        command.Parameters.AddWithValue("@Identifier", payrollData.Identifier);
                        command.Parameters.AddWithValue("@AccountNumber", payrollData.AccountNumber);
                        command.Parameters.AddWithValue("@Amount", payrollData.Amount);
                        command.Parameters.AddWithValue("@Payee", payrollData.Payee);
                        command.Parameters.AddWithValue("@PayrollPeriod", payrollData.PayrollPeriod);
                        command.Parameters.AddWithValue("@Description", payrollData.Description);
                        command.Parameters.AddWithValue("@TransactionType", payrollData.TransactionType);
                        command.Parameters.AddWithValue("@Department", payrollData.Department);
                        command.Parameters.AddWithValue("@CostCenter", payrollData.CostCenter);
                        command.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                        var result = command.ExecuteNonQuery();
                        return result > 0;
                    }
                }
            }
            catch (Exception)
            {
                return false;
            }
        }

        /// <summary>
        /// Insert multiple payroll records in a batch
        /// </summary>
        /// <param name="payrollDataList">List of payroll data to insert</param>
        /// <returns>Number of records successfully inserted</returns>
        public int InsertPayrollDataBatch(List<PayrollData> payrollDataList)
        {
            if (payrollDataList == null || payrollDataList.Count == 0)
                return 0;

            int successCount = 0;
            
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    using (var transaction = connection.BeginTransaction())
                    {
                        try
                        {
                            var sql = @"
                                INSERT INTO PayrollIntegration 
                                (Identifier, AccountNumber, Amount, Payee, PayrollPeriod, Description, TransactionType, Department, CostCenter, CreatedDate)
                                VALUES 
                                (@Identifier, @AccountNumber, @Amount, @Payee, @PayrollPeriod, @Description, @TransactionType, @Department, @CostCenter, @CreatedDate)";

                            foreach (var payrollData in payrollDataList)
                            {
                                using (var command = new SqlCommand(sql, connection, transaction))
                                {
                                    command.Parameters.AddWithValue("@Identifier", payrollData.Identifier);
                                    command.Parameters.AddWithValue("@AccountNumber", payrollData.AccountNumber);
                                    command.Parameters.AddWithValue("@Amount", payrollData.Amount);
                                    command.Parameters.AddWithValue("@Payee", payrollData.Payee);
                                    command.Parameters.AddWithValue("@PayrollPeriod", payrollData.PayrollPeriod);
                                    command.Parameters.AddWithValue("@Description", payrollData.Description);
                                    command.Parameters.AddWithValue("@TransactionType", payrollData.TransactionType);
                                    command.Parameters.AddWithValue("@Department", payrollData.Department);
                                    command.Parameters.AddWithValue("@CostCenter", payrollData.CostCenter);
                                    command.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                                    var result = command.ExecuteNonQuery();
                                    if (result > 0)
                                        successCount++;
                                }
                            }
                            
                            transaction.Commit();
                        }
                        catch (Exception)
                        {
                            transaction.Rollback();
                            return 0;
                        }
                    }
                }
            }
            catch (Exception)
            {
                return 0;
            }

            return successCount;
        }

        /// <summary>
        /// Clear payroll data for a specific identifier
        /// </summary>
        /// <param name="identifier">Payroll identifier to clear</param>
        /// <returns>True if successful, false otherwise</returns>
        public bool ClearPayrollData(string identifier)
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    var sql = "DELETE FROM PayrollIntegration WHERE Identifier = @Identifier";

                    using (var command = new SqlCommand(sql, connection))
                    {
                        command.Parameters.AddWithValue("@Identifier", identifier);
                        command.ExecuteNonQuery();
                        return true;
                    }
                }
            }
            catch (Exception)
            {
                return false;
            }
        }

        /// <summary>
        /// Execute custom SQL command
        /// </summary>
        /// <param name="sql">SQL command to execute</param>
        /// <returns>Number of affected rows</returns>
        public int ExecuteCommand(string sql)
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    using (var command = new SqlCommand(sql, connection))
                    {
                        return command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception)
            {
                return -1;
            }
        }

        /// <summary>
        /// Get payroll data count for verification
        /// </summary>
        /// <param name="identifier">Payroll identifier</param>
        /// <returns>Number of records</returns>
        public int GetPayrollDataCount(string identifier)
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    var sql = "SELECT COUNT(*) FROM PayrollIntegration WHERE Identifier = @Identifier";

                    using (var command = new SqlCommand(sql, connection))
                    {
                        command.Parameters.AddWithValue("@Identifier", identifier);
                        var result = command.ExecuteScalar();
                        return Convert.ToInt32(result);
                    }
                }
            }
            catch (Exception)
            {
                return -1;
            }
        }

        /// <summary>
        /// Create the PayrollIntegration table if it doesn't exist
        /// </summary>
        /// <returns>True if successful, false otherwise</returns>
        public bool CreatePayrollIntegrationTable()
        {
            try
            {
                using (var connection = new SqlConnection(_connectionString))
                {
                    connection.Open();
                    
                    var sql = @"
                        IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='PayrollIntegration' AND xtype='U')
                        CREATE TABLE PayrollIntegration (
                            Id int IDENTITY(1,1) PRIMARY KEY,
                            Identifier nvarchar(50) NOT NULL,
                            AccountNumber nvarchar(20) NOT NULL,
                            Amount decimal(18,2) NOT NULL,
                            Payee nvarchar(150) NOT NULL,
                            PayrollPeriod datetime NOT NULL,
                            Description nvarchar(250),
                            TransactionType nvarchar(50),
                            Department nvarchar(50),
                            CostCenter nvarchar(50),
                            CreatedDate datetime DEFAULT GETDATE(),
                            INDEX IX_PayrollIntegration_Identifier (Identifier),
                            INDEX IX_PayrollIntegration_PayrollPeriod (PayrollPeriod)
                        )";

                    using (var command = new SqlCommand(sql, connection))
                    {
                        command.ExecuteNonQuery();
                        return true;
                    }
                }
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}
