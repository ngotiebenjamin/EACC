using System;

namespace SageHRMIS.DatabaseConnector
{
    /// <summary>
    /// Represents payroll data to be sent to SageHRMIS database
    /// </summary>
    public class PayrollData
    {
        public string Identifier { get; set; }
        public string AccountNumber { get; set; }
        public decimal Amount { get; set; }
        public string Payee { get; set; }
        public DateTime PayrollPeriod { get; set; }
        public string Description { get; set; }
        public string TransactionType { get; set; }
        public string Department { get; set; }
        public string CostCenter { get; set; }
        
        public PayrollData()
        {
            Identifier = string.Empty;
            AccountNumber = string.Empty;
            Amount = 0;
            Payee = string.Empty;
            PayrollPeriod = DateTime.MinValue;
            Description = string.Empty;
            TransactionType = string.Empty;
            Department = string.Empty;
            CostCenter = string.Empty;
        }
        
        public PayrollData(string identifier, string accountNumber, decimal amount, string payee, 
                          DateTime payrollPeriod, string description, string transactionType = "", 
                          string department = "", string costCenter = "")
        {
            Identifier = identifier ?? string.Empty;
            AccountNumber = accountNumber ?? string.Empty;
            Amount = amount;
            Payee = payee ?? string.Empty;
            PayrollPeriod = payrollPeriod;
            Description = description ?? string.Empty;
            TransactionType = transactionType ?? string.Empty;
            Department = department ?? string.Empty;
            CostCenter = costCenter ?? string.Empty;
        }
    }
}
