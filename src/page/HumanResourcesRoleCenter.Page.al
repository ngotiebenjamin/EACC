page 52203621 "HR Role Center"
{
    Caption = 'Human Resources Role Center';
    PageType = RoleCenter;
    ApplicationArea = all;
    UsageCategory = Administration;
    layout
    {
        area(rolecenter)
        {
            part(Control104; Headlines)
            {
                ApplicationArea = all;
            }
            part(Control1901851508; "Hr Activities")
            {
                ////AccessByPermission = TableData "Sales Shipment Header" = R;
                ApplicationArea = all;
            }
            part("User Tasks Activities"; "User Tasks Activities")
            {
                ApplicationArea = all;
            }
            part("Emails"; "Email Activities")
            {
                ApplicationArea = all;
            }
            part(ApprovalsActivities; "Approvals Activities")
            {
                ApplicationArea = all;
            }
            part(Control14; "Appraisal Activities")
            {
                ApplicationArea = all;
            }
            part(Control1907692008; "Active Employees")
            {
                ApplicationArea = all;

            }
        
            part(Control1; "Trailing Sales Orders Chart")
            {
                //AccessByPermission = TableData "Sales Shipment Header" = R;
                ApplicationArea = all;
                Visible = false;
            }
            part(Control4; "My Job Queue")
            {
                ApplicationArea = all;
                Visible = false;
            }

            systempart(Control1901377608; MyNotes)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // action("Test Group")
            // {
            //     ApplicationArea = all;
            //     Image = StepInto;
            //     RunObject = codeunit "Leave Balance Reminder";
            // }
        }
        area(Embedding)
        {
            action(DimensionsList)
                    {
                         ApplicationArea = all;
                        Caption = 'Dimensions';
                        RunObject = Page "Dimensions Ext";  
                  
                    }
            action("Portal Approvals")
            {
                Caption = 'Portal Approval Requests';
                RunObject = page "Portal Approvals";
            }
            action("Document Types")
            {
                Caption = 'Document Types';
                RunObject = page "Document Types";
            }
         
          
         
        }
        area(sections)
        {
            group(Action76)
            {
                Caption = 'Employee Management';
                Image = Sales;
                ToolTip = 'Create Employees and manage their data';
                action(Action61)
                {
                    ApplicationArea = all;
                    Caption = 'New Employees';
                    Image = Customer;


                    RunObject = Page "New Employee List";
                    RunPageLink = "Employee Status" = const(New);
                    ToolTip = 'View or edit detailed information for the employees. From each employee card, you can open related information, such as leave statistics.';
                }
                action("Employees Pending Approval")
                {
                    ApplicationArea = all;
                    Caption = 'Employees Pending Approval';


                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const("Pending Approval");
                    ToolTip = 'Make offers to customers to sell certain products on certain delivery and payment terms. While you negotiate with a customer, you can change and resend the sales quote as much as needed. When the customer accepts the offer, you convert the sales quote to a sales invoice or a sales order in which you process the sale.';
                }
                action("All Employees")
                {
                    ApplicationArea = all;
                    Caption = 'All Employees';


                    RunObject = Page "Employee List-Read Only";
                }
                action("Active Contract Employees")
                {
                    ApplicationArea = all;
                    Caption = 'Contract Employees';


                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const(active), "Nature Of Employment" = const(contract);
                    ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                }
                action("Seconded Employees")
                {
                    ApplicationArea = all;
                    Caption = 'Seconded Employees';


                    RunObject = Page "Seconded Employee List";
                    RunPageLink = "Employee Status" = const(active);
                    ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                }
                action("Inactive Employees List")
                {
                    ApplicationArea = all;
                    Caption = 'Inactive Employees';
                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const(Inactive);//, "Nature Of Employment" = const(contract);
                }
                action("Terminated Employees List")
                {
                    ApplicationArea = all;
                    Caption = 'Terminated Contract Employees';
                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const(Terminated), "Nature Of Employment" = const(contract);
                }
                action("Employee Change Request")
                {
                    ApplicationArea = all;
                    Caption = 'New Employee Change Requests';
                    RunObject = Page "Employee Change Request";
                    RunPageLink = "Approval Status" = const(New);
                    ToolTip = 'Record Employee Bio Data Changes';
                }
                action("Employee Change Requests Pending Approval")
                {
                    ApplicationArea = all;
                    Caption = 'Employee Change Requests Pending Approval';
                    RunObject = Page "Employee Change Request";
                    RunPageLink = "Approval Status" = const("Pending Approval");
                    ToolTip = 'Record Employee Bio Data Changes';
                }
                action("Employee Change Requests Approved")
                {
                    ApplicationArea = all;
                    Caption = 'Employee Change Requests Approved';
                    RunObject = Page "Employee Change Request";
                    RunPageLink = "Approval Status" = const(Approved);
                    ToolTip = 'Record Employee Bio Data Changes';
                }
                group("Employee Reports")
                {
                    action("Employee List")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee List';


                        RunObject = report "Employee List";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee qualifications")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee qualifications';


                        RunObject = report "Employement Qualification";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Next of Kin")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Next of Kin';


                        RunObject = report "Employee Next of Kin";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Inactive Employees")
                    {
                        ApplicationArea = all;
                        Caption = 'Inactive Employees';


                        RunObject = report "Ianctive Employees (Periodic)";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Staff Ageing Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Staff Ageing Report';


                        RunObject = report "Employee Retirement Ages";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Contacts")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Contacts';


                        RunObject = report "Employee Contact List";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Beneficiaries")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Beneficiaries';


                        RunObject = report "Employee Beneficiaries";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Professional Bodies")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Professional Bodies';


                        RunObject = report "Employee Proffessional Bodies";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Gender List")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Gender List';


                        RunObject = report "Employee Gender List";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Marital Status")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Marital Status';
                        RunObject = report "Employee Marital Status";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Diversity List")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Diversity List';


                        RunObject = report "Employee Diversity List";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Management Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Management Report';


                        RunObject = report "Employee Management Report";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Statutory Details")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Statutory Details';


                        RunObject = report "Employee Statutory Details";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }
                    action("Employee Work History")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Work History';


                        RunObject = report "Employement Work History";
                        ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                    }

                }
                group("Contract Management")
                {
                    
                    action("New Contracts")
                    {
                        ApplicationArea = all;
                        Caption = 'Contract Creation';
                        RunObject = Page "Contract Creation List";
                        RunPageLink = "Nature of Change" = const("New Contract");
                        ToolTip = 'Create new contract for new employees and assign them';
                    }
                    action("Contract Renewal")
                    {
                        ApplicationArea = all;
                        Caption = 'Contract Renewals';
                        Image = Reminder;


                        RunObject = Page "Contract Renewal List";
                        ToolTip = 'Renew expired and in progress contracts for employees';
                    }
                    action("Contract Change Condition")
                    {
                        ApplicationArea = all;
                        Caption = 'Contract Change Condition';
                        Image = Reminder;


                        RunObject = Page "Contract Change Condition List";
                        ToolTip = 'Renew expired and in progress contracts for employees';
                    }
                    action("Grant Details")
                    {
                        ApplicationArea = all;
                        Caption = 'Grant List';
                        Image = Reminder;


                        RunObject = Page "Grant List";
                        ToolTip = 'Renew expired and in progress contracts for employees';
                    }
                    group("Contract Reports")
                    {
                        action("Employee Contract Details")
                        {
                            ApplicationArea = all;
                            Caption = 'Employee Contract Details';


                            RunObject = report "Employee contract Details";
                            ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                        }
                        action("Employee Grants")
                        {
                            ApplicationArea = all;
                            Caption = 'Employee Grants';


                            RunObject = report "Employee Donors";
                            ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                        }
                        action("Contract Change Details")
                        {
                            ApplicationArea = all;
                            Caption = 'Contract Change Details';


                            RunObject = report "Contract Change Details";
                            ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                        }
                        action("New Contract Details")
                        {
                            ApplicationArea = all;
                            Caption = 'New Contract Details';


                            RunObject = report "New Contract Details";
                            ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                        }
                        action("Staff Per Contract Type")
                        {
                            ApplicationArea = all;
                            Caption = 'Employee Nature of Contract';


                            RunObject = report "Staff Per Contract Types";
                            ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                        }
                    }
                    Group("Contract Setups")
                    {
                        Caption = 'Setups';
                        action("Employment Contracts")
                        {
                            ApplicationArea = all;
                            Caption = 'Employment Contracts';
                            RunObject = Page "Employment Contracts";
                        }
                    }
                }

            }
            group(Action63)
            {
                Caption = 'Job Management';
                Image = FiledPosted;
                ToolTip = 'View history for sales, shipments, and inventory.';
                group("Job Creation")
                {
                    action("New Jobs")
                    {
                        ApplicationArea = all;
                        Caption = 'New Jobs';
                        Image = Vendor;


                        RunObject = Page "Hr Jobs";
                        ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
                    }
                    action("Jobs Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Jobs Pending Approval';


                        RunObject = Page "Hr Jobs Pending Approval";
                        ToolTip = 'Create purchase quotes to represent your request for quotes from vendors. Quotes can be converted to purchase orders.';
                    }
                    action("Approved Jobs")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Jobs';


                        RunObject = Page "Approved Hr Jobs";
                        ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                    }
                }
                group("Employee Requisition")
                {
                    action("Open Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'Open Job Requisitions';
                        Image = Vendor;


                        RunObject = Page "Hr Job Requisition";
                        ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
                    }
                    action("Job Requisitions Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Job Requisitions Pending Approval';


                        RunObject = Page "Hr Job Requisition PA";
                        ToolTip = 'Create purchase quotes to represent your request for quotes from vendors. Quotes can be converted to purchase orders.';
                    }
                    action("Approved Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Job Requisitions';


                        RunObject = Page "Approved Hr Job Requisition";
                        ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                    }
                    action("Advertised Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'Advertised Job Requisitions';
                        RunObject = Page "Advertised Hr Job Requisition";
                        ToolTip = 'Create purchase quotes to represent your request for quotes from vendors. Quotes can be converted to purchase orders.';
                    }
                    action("Closed Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Job Requisitions';
                        RunObject = Page "Closed Hr Job Requisition";
                        ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                    }
                    action("Non Responsive Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'Non Responsive Job Requisitions';
                        RunObject = Page "Non Responsive Requisition";
                        ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                    }
                    action("All Approved Job Requisitions")
                    {
                        ApplicationArea = all;
                        Caption = 'All Approved Job Requisitions';
                        RunObject = Page "Approved Job Requisitions";
                        ToolTip = 'Create purchase quotes to represent your request for quotes from vendors. Quotes can be converted to purchase orders.';
                    }
                    action("Job Adverts")
                    {
                        ApplicationArea = all;
                        Caption = 'Job Adverts';
                        RunObject = Page "Job Adverts";
                    }
                    action("Recruitment Plans")
                    {
                        ApplicationArea = all;
                        Caption = 'Recruitment Plans';
                        RunObject = Page "Recruitment Plans";
                    }
                }
                group("Job Setups")
                {
                    Caption = 'Setups';
                    
                    action(Locations)
                    {
                        Visible = false;
                       ApplicationArea = all;
                        Caption = 'Locations';
                        RunObject = Page "Dimension Value List"; 
                        RunPageLink = "Global Dimension No." =const(5);
                    }
                    action("Sitting Locations")
                    {
                         Visible = false;
                        ApplicationArea = all;
                        Caption = 'Sitting Locations';
                        RunObject = Page "Stting Locations";
                    }
                }
                group(JobReports)
                {
                    Caption ='Reports';
                    action("Establishment Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Establishment Report';
                        Image = Document;
                        RunObject = report "Establishment Report";
                    }
                }

            }
            group(Action150)
            {
                Caption = 'Employee Recruitment';
                action("Recruitment Documents")
                {
                    ApplicationArea = all;
                    Caption = 'Recruitment Documents';
                    Image = Document;
                    RunObject = Page "Recruitment Documents";
                }
                action("Job Applicant Profiles")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicant Profiles';
                    Image = Item;


                    RunObject = Page "Job Applicant Profile";
                   
                }
                action("Shortlisting Committee")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisting Committee';
                    Image = Item;


                    RunObject = Page "Shortlisting Commitee";
                   
                }
                action("Job Applications")
                {
                    ApplicationArea = all;
                    Caption = 'Draft Job Applications';
                    Image = Item;
                    RunObject = Page "Job Application List";
                    RunPageLink = "Job Application status" = filter(Application);
                }
                 action("Submitted Job Applications")
                {
                    ApplicationArea = all;
                    Caption = 'Submitted Job Applications';
                    Image = Item;
                    RunObject = Page "Job Application List";
                    RunPageLink = "Job Application status" = filter(Submited);
                }
                action("Long Listed Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Long Listed Applicants';
                    Image = Item;


                    RunObject = Page "Long List Job Applicants";
                   
                }
                action("Unsuccessful Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Unsuccessful Job Applicants';
                    Image = Item;


                    RunObject = Page "Unsuccessful Job Applicants";
                   
                }
                action("Shortlisted Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisted Applicants';
                    Image = Item;


                    RunObject = Page "ShortListed Job Applicants";
                   
                }
                action("Interview List")
                {
                    ApplicationArea = all;
                    Caption = 'Interview List';
                    Image = Item;


                    RunObject = Page "Interview List";
                   
                }
                action("Interviewing Commitee")
                {
                    ApplicationArea = all;
                    Caption = 'Interviewing Commitee';
                    Image = Item;


                    RunObject = Page "Interviewing Commitee";
                   
                }
                action("Applicants Invited for Interview")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Invited for Interview';
                    Image = Item;


                    RunObject = Page "Aplcts Invited For Interview";
                   
                }
                action("Applicants Sent Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Sent Regret Letter';
                    Image = Item;


                    RunObject = Page "Applicants Sent Regret Letter";
                   
                }
                action("Applicants Offer Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Offer Letter';
                    Image = Item;


                    RunObject = Page "Applicants Sent Offer Letter";
                   
                }
                    action("Applicants Reserved")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Reserved';
                    Image = Item;


                    RunObject = Page "Reserved Applicants";
                   
                }
                action("Job Applicants Employeed")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicants Employeed';
                    Image = Item;


                    RunObject = Page "Employed Job Applicants";
                   
                }
                group(RecruitmentSetup)
                {
                    Caption ='Setup';
                    action("Psychometric Questions")
                    {
                         ApplicationArea = all;
                        RunObject = Page "Sychometric Questions";
                    }
                    action("Academic Institutions")
                    {
                        ApplicationArea = all;
                        Caption = 'Academic Institutions';
                        RunObject = Page "Academic Institutions";
                    }
                }
            }
            group(Action62)
            {
                Caption = 'Leave Management';
                ToolTip = 'Manage physical or service-type items that you trade in by setting up item cards with rules for pricing, costing, planning, reservation, and tracking. Set up storage places or warehouses and how to transfer between such locations. Count, adjust, reclassify, or revalue inventory.';
                action(Action93)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Applications';
                    Image = Item;


                    RunObject = Page "Leave Application List";
                   
                }
                action(Action100)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Recall Applications';
                    Image = Item;


                    RunObject = Page "Leave Recall List";
                   
                }
                action(Action96)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Adjustments';


                    RunObject = Page "Leave Adjustment List";
                    ToolTip = 'Post item transactions directly to the item ledger to adjust inventory in connection with purchases, sales, and positive or negative adjustments without using documents. You can save sets of item journal lines as standard journals so that you can perform recurring postings quickly. A condensed version of the item journal function exists on item cards for quick adjustment of an items inventory quantity.';
                }
                action(Action97)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Plan';


                    RunObject = Page "Leave Plan List";
                    ToolTip = 'Post item transactions directly to the item ledger to adjust inventory in connection with purchases, sales, and positive or negative adjustments without using documents. You can save sets of item journal lines as standard journals so that you can perform recurring postings quickly. A condensed version of the item journal function exists on item cards for quick adjustment of an items inventory quantity.';
                }
                action(Action99)
                {
                    ApplicationArea = all;
                    Caption = 'Sick Leave';


                    RunObject = Page "Sick Leave Application List";
                    ToolTip = 'Post item transactions directly to the item ledger to adjust inventory in connection with purchases, sales, and positive or negative adjustments without using documents. You can save sets of item journal lines as standard journals so that you can perform recurring postings quickly. A condensed version of the item journal function exists on item cards for quick adjustment of an items inventory quantity.';
                }
                group("Leave Setups")
                {
                    action("Leave general setup")
                    {
                        ApplicationArea = all;
                        Caption = 'Leave General Setup';


                        RunObject = Page "Leave Setup";
                        
                    }
                    action("Leave Types")
                    {
                        ApplicationArea = all;
                        Caption = 'Leave Types';


                        RunObject = Page "Leave Types Setup";
                        

                    }
                    action("Leave Calender")
                    {
                        ApplicationArea = all;
                        Caption = 'Leave Calender';


                        RunObject = Page "HR Leave Calendar List";
                        

                    }
                    group("Leave Reports")
                    {
                        action("Leave Balances")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Balances';


                            RunObject = report "Leave Balances";
                            
                        }
                        action("Leave Liability")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Liability';


                            RunObject = report "Leave Liability";
                            
                        }
                        action("Leave Application History")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Reports';


                            RunObject = report "Leave Application History";
                            
                        }
                        action("Annual Leave Balances")
                        {
                            ApplicationArea = all;
                            Caption = 'Annual Leave Balances';


                            RunObject = report "Annual Leave Balances";
                            
                        }
                        action("Leave Days Dropped")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Days Dropped';


                            RunObject = report "Leave Days Dropped";
                            
                        }
                        action("Leave Plan Schedule")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Plan Schedule';


                            RunObject = report "Leave Plan Schedule";
                            
                        }
                        action("Monthly Leave Application History")
                        {
                            ApplicationArea = all;
                            Caption = 'Monthly Leave Application History';


                            RunObject = report "Monthly Leave Apps History";
                            
                        }
                        action("Leave Utilization Report")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Utilization Report"';


                            RunObject = report "Leave Utilization Report";
                            
                        }
                    }
                }
            }
            group("Performance Management")
            {
                Caption = 'Performance Management';
                group(Setups)
                {
                    action("Type of Support")
                    {
                        ApplicationArea = all;
                        Caption = 'Type of Support';


                        RunObject = page "Type Of Support";
                        
                    }
                    action("Appraisal ratings")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal ratings';


                        RunObject = page "Appraisal Ratings";
                        
                    }
                    action("Appraisal Calender")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal Calender';


                        RunObject = page "Appraisal Calender";
                        
                    }
                    action("Strategic Objectives")
                    {
                        ApplicationArea = all;
                        Caption = 'Strategic Objectives';
                        RunObject = page "Strategic Objectives";
                    }
                    action("KRA List")
                    {
                        ApplicationArea = all;
                        Caption = 'Key Result Areas';
                        RunObject = page "KRA List";
                    }
                    action("Competence Categories")
                    {
                        ApplicationArea = all;
                        Caption = 'Competence Categories';


                        RunObject = page "Competence Categories";
                        
                    }
                    action("Competence Behaviours")
                    {
                        ApplicationArea = all;
                        Caption = 'Competence Behaviours';


                        RunObject = page "Competence Categoreis Behavior";
                        
                    }

                }
                group("Annual Appraisal")
                {
                    action("Objective Setting List")
                    {
                        ApplicationArea = all;
                        Caption = 'Target Setting List';


                        RunObject = page "Objective Setting  List";
                        
                    }
                    action("Supervisor One Objective List")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective List';


                        RunObject = page "Supervisor One obj. List";
                        
                    }
                    action("Overview Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Superviser Two Objective Approval List';


                        RunObject = page "Supervisor[2] obj. List";
                        
                    }
                    action("Mid Year Appraisee List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Appraisee List';


                        RunObject = page "MY Appraisee List";
                        
                    }
                    action("Mid Year Line Manager List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Line Manager List';


                        RunObject = page "MY Supervisor List";
                        
                    }
                    action("Mid Year Agreement List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Agreement List';


                        RunObject = page "MY Agreement List";
                        
                    }
                    action("Mid Year Overview List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Supervisor Two List';


                        RunObject = page "MY Overview List";
                        
                    }
                    action("End Year Appraisee List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Appraisee List';


                        RunObject = page "EY Appraisee List";
                        
                    }
                    action("End Year Line Manager List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Line Manager List';


                        RunObject = page "EY Supervisor List";
                        
                    }

                    action("End Year Agreement List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Agreement List';


                        RunObject = page "EY Agreement  List";
                        
                    }
                    action("End Year Overview List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Supervisor Two List';


                        RunObject = page "EY Overview List";
                        
                    }
                    action("Closed Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal List';


                        RunObject = page "Closed Appraisal";
                        
                    }
                    action("Nulified Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Nulified Appraisal List';
                        RunObject = page "Nullified Appraisal";
                    }
                }
                group("Short Term Appraisal")
                {
                    action("Short Term Objective Setting List")
                    {
                        ApplicationArea = all;
                        Caption = 'Target Setting List';


                        RunObject = page "Sh Objective Setting  List";
                        
                    }
                    action("Supervisor One Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective Approval List';


                        RunObject = page "Sh Line Manager obj. List";
                        
                    }
                    action("Supervisor[2] Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Supervisor Two Objective Approval List';


                        RunObject = page "Sh Overview Manager obj. List";
                        
                    }
                    action("Appraisee Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal List';


                        RunObject = page "Sh Appraisee List";
                        
                    }
                    action("Appraiser Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Appraisal List';
                        RunObject = page "Sh Supervisor List";
                    }
                       action("Short term Agreement Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Agreement Appraisal List';
                        RunObject = page "Sh Agreement  List";
                    }
                    action("Overview Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Supervisor Two Appraisal List';
                        RunObject = page "Sh Overview List";
                    }
                    action("Closed Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisals';


                        RunObject = page "Sh Closed Appraisal";
                        
                    }
                    action("Short Term Nullified Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';


                        RunObject = page "Sh Nullified Appraisal";
                        
                    }

                }
                group("Probation Appraisal")
                {
                    action("Appraisee Objective Setting")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Target Setting List';


                        RunObject = page "NE Objective Setting  List";
                        
                    }
                    action("Supervisor One Objective Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective Approval';


                        RunObject = page "NE Line Manager obj. List";
                        
                    }
                    action("Supervisor[2] Objective Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Supervisor Two Manager Objective Approval';


                        RunObject = page "NE Overview List";
                        
                    }
                    action("Appraisee Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal';


                        RunObject = page "NE Appraisee List";
                        
                    }
                    action("Supervisor One Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Appraisal List';


                        RunObject = page "NE Supervisor List";
                        
                    }
                    action("Overview Appraisal Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Supervisor Two Appraisal Approval';


                        RunObject = page "NE Overview List";
                        
                    }
                    action("Closed Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal';


                        RunObject = page "NE Closed Appraisal";
                        
                    }
                    action("Nullified Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';


                        RunObject = page "NE Nullified Appraisal";
                        
                    }
                }
                group("Perfomance Improvement Appraisal")
                {
                    action("PIP Appraisee Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal';


                        RunObject = page "PIP Appraisee List";
                        
                    }
                    action("PIP Line Manager Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Appraisal List';


                        RunObject = page "PIP Supervisor List";
                        
                    }
                    action("PIP Overview Appraisal Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Supervisor Two Appraisal Approval';


                        RunObject = page "PIP Overview List";
                        
                    }
                    action("PIP Closed Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal';


                        RunObject = page "PIP Closed Appraisal";
                        
                    }
                    action("PIP Nullified Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';
                        RunObject = page "PIP Nullified Appraisal";
                        
                    }
                }
                group("Appraisal Reports")
                {
                    Caption = 'Reports';
                    action("Employee Eligible for 1 point")
                    {
                        Visible = false;
                        ApplicationArea = all;
                        Caption = 'Employee Eligible for 1 point';
                        RunObject = Report "Employee Eligible For 1 Point";
                    }
                    action("Appraisal list")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal list';
                        RunObject = Report "Appraisal List";
                    }
                    action("Appraisal Report")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Appraisal Report";
                    }
                    action("Performance history")
                    {
                        ApplicationArea = all;
                        Caption = 'Performance History';
                        RunObject = Report "Perfomance History";
                    }
                    action("App. Status per department")
                    {
                        ApplicationArea = all;
                        Caption = 'App. Status per department';
                        RunObject = Report "App. Status Per Department";
                    }
                    action("App. Status")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal Status';
                        RunObject = Report "Appraisal Status";
                    }
                    action("Training needs from appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Training needs from appraisal';
                        RunObject = Report "Training Needs From Appraisal";
                    }
                }
            }
            group("Payroll Management")
            {
                group("Payroll Processing")
                {
                    action("Payroll List")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll List';


                        RunObject = page "Payroll List";
                        
                    }
                    group("Staff & Board Allowances")
                    {
                        action("Allowances List")
                        {
                            ApplicationArea = All;
                            Caption = 'Staff & Commissioners  Allowance List';
                            RunObject = Page "Allowance Request List";
                            RunPageView = where(Status = const(New), "Request Type" = const("Staff_Board Allowance"));
                        }
                        action("Allowances Pending Approval")
                        {
                            ApplicationArea = All;
                            Caption = 'Allowance List Pending Approval';
                            RunObject = Page "Allowance Request Pending App";
                            RunPageView = where(Status = const("Pending Approval"), "Request Type" = const("Staff_Board Allowance"));
                        }
                        action("Approved Allowances List")
                        {
                            ApplicationArea = All;
                            Caption = 'Approved Allowance Request';
                            RunObject = Page "Approved Allowance Request";
                            RunPageView = where(Status = const(Approved), Posted = const(False), "Request Type" = const("Staff_Board Allowance"));
                        }
                        action("Posted Allowances List")
                        {
                            ApplicationArea = All;
                            Caption = 'Posted Allowance List';
                            RunObject = Page "Posted Allowance Request";
                            RunPageView = where(Status = const(Approved), Posted = const(True), "Request Type" = const("Staff_Board Allowance"));
                        }
                    }
                }
                group("Payroll Setups")
                {
                    action(Earnings)
                    {
                        ApplicationArea = all;
                        Caption = 'Earnings';
                        RunObject = page Earnings;
                    }
                    action(Deductions)
                    {
                        ApplicationArea = all;
                        Caption = 'Deductions';
                        RunObject = page Deductions;
                    }
                    action("Payroll Transactions Code")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll Transactions Codes';
                        RunObject = page "Payroll Transaction Codes";
                        
                    }                    
                    action("Paye Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Paye Matrix';


                        RunObject = page "PAYE Matrix";
                        
                    }
                    action("Bracket Tables")
                    {
                        ApplicationArea = all;
                        Caption = 'Bracket Tables';
                        RunObject = page "Bracket Tables";
                    }
                    action("Rates & Ceillings")
                    {
                        ApplicationArea = all;
                        Caption = 'Rates & Ceillings';


                        RunObject = page "Payroll Rates & Ceillings";
                        
                    }
                    action("Payroll Scales")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Scales';


                        RunObject = page "Employee Payroll Scales";
                        
                    }
                    action("Per Diem Scales")
                    {
                        ApplicationArea = all;
                        Caption = 'Staff & Commissioner Allowances Setup';
                        RunObject = page "Per Diem Scales";
                        
                    }
                    action("Posting Groups")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Posting Groups';
                        RunObject = page "Employee Posting Groups";
                        
                    }

                    action("Payroll Historical Data")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Historical Data';
                        Visible  = false;
                        RunObject = page "Payroll Historical Data";
                    }
                    action("Payroll Parent Transactions")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Parent Transactions';
                        RunObject = page "Payroll Parent Transactions";
                        
                    }
                    action("Kenya Bank Codes")
                    {
                        ApplicationArea = all;
                        Caption = 'Kenya Bank Codes';
                        RunObject = page "Kenya Bank Codes";
                    }
                    action("Bank Branch Codes")
                    {
                        ApplicationArea = all;
                        Caption = 'Bank Branch Codes';
                        RunObject = page "Bank Branch Codes";
                    }

                }
                group("Periodic Activies")
                {
                    action("P9 Years")
                    {
                        ApplicationArea = all;
                        Caption = 'P9 Years';
                        RunObject = page "p9 Years";
                        
                    }
                    action("Payroll Periods")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Periods';
                        RunObject = page "Payroll Periods";
                        
                    }
                    action("P10 File")
                    {
                        ApplicationArea = all;
                        Caption = 'p10 File';
                        RunObject = report "Generate P10 File";
                        
                    }
                    action("EFT File")
                    {
                        ApplicationArea = all;
                        Caption = 'EFT File';
                        RunObject = report "Create EFT File";
                        
                    }
                      action("Generate Payroll Journal")
                    {
                        Image = InsertCurrency;
                        RunObject = Report "Post Payroll";
                        ApplicationArea = All;
                    }
                    action("Generate EFT")
                    {
                        Image =Payment;
                        RunObject = Report "Create Payroll EFT";
                        ApplicationArea = All;
                    }
                    action("Historical Data")
                    {
                        ApplicationArea = all;
                        Visible = false;
                        Caption = 'Historical Data';
                        RunObject = page "Payroll period trans list";
                        ToolTip = 'View or edit the codes for item charges that yo ';
                    }
                    action("Gratuity Payments")
                    {
                        ApplicationArea = all;
                        Caption = 'Gratuity Payments';
                        RunObject = page "Gratuity Payments";
                        
                    }
                    action("Salary increment")
                    {
                        Visible =false;
                        ApplicationArea = all;
                        Caption = 'Salary increment';
                        RunObject = report "Salary Increment";
                    }
                }
                group("Payroll Reports")
                {
                    action(EarningsDeductions)
                    {
                        ApplicationArea = all;
                        Caption = 'Earnings & Deductions';
                        RunObject = report EarningsDeductions;
                    }
                    action(EarningsDeductionsSummary)
                    {
                        ApplicationArea = all;
                        Caption = 'Earnings & Deductions Summary';
                        RunObject = report EarningsDeductionsSummary;
                    }
                    action(EarningsDeductionsAudit)
                    {
                        ApplicationArea = all;
                        Caption = 'Earnings & Deductions Audit';
                        RunObject = report EarningsDeductionsAudit;
                    }
                    action("Attachment Payroll Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Attachment Payroll Report';
                        RunObject = report "Attachment Payroll Report";
                    }
                    action("Per Item Listing")
                    {
                        ApplicationArea = all;
                        Caption = 'Per Item Listing';
                        RunObject = report "Per Item Listing";
                    }

                    action("Payroll Deductions Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Deductions Report';


                        RunObject = report "Payroll Deductions Report";
                        
                    }
                    action("Individual Deductions")
                    {
                        ApplicationArea = all;
                        Caption = 'Individual Deductions';


                        RunObject = report "Payroll Deductions";
                        
                    }
                    action("Payroll Income Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Income Report';


                        RunObject = report "Payroll Allowances";
                        
                    }
                    action("Individual Allowance")
                    {
                        ApplicationArea = all;
                        Caption = 'Individual Allowance';


                        RunObject = report "Create EFT File";
                        
                    }
                    action("Payroll Company Deductions")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Company Deductions';


                        RunObject = report "Payroll Company Deductions";
                        
                    }
                    action("NSSF Report")
                    {
                        ApplicationArea = all;
                        Caption = 'NSSF Report';
                        RunObject = report "NSSF Report";
                    }
                    action("SHIF Report")
                    {
                        ApplicationArea = all;
                        Caption = 'SHIF Report';


                        RunObject = report "SHIF Report";
                        
                    }
                    action("PAYE Report")
                    {
                        ApplicationArea = all;
                        Caption = 'PAYE Report';


                        RunObject = report "Payroll Paye Report";
                        
                    }
                    action("Net Pay Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Net Pay Report';
                        RunObject = report "Net Pay"; 
                    }
                    action("Bank Remmitance")
                    {
                        ApplicationArea = all;
                        Caption = 'Bank Remmitance';
                        RunObject = report "Bank Remmitance";
                    }
                    action("Payroll Summary Company")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Company';


                        RunObject = report "Payroll Company Report";
                        
                    }
                    action("Payroll Summary Breakdown")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Breakdown';


                        RunObject = report "Payroll Summary Break Down";
                        
                    }
                    action("Payroll Summary Standard")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Standard';


                        RunObject = report "Payroll Summary Standard";
                        
                    }
                    action("P9")
                    {
                        ApplicationArea = all;
                        Caption = 'P9';
                        RunObject = report "P9 Report";
                    }
                    action("P10File")
                    {
                        ApplicationArea = all;
                        Caption = 'p10 File';
                        RunObject = report "Generate P10 File";
                        
                    }
                    action("Less than a third")
                    {
                        ApplicationArea = all;
                        Caption = 'Less than a third';
                        RunObject = report "Less than a third"; 
                    }
                    action("Gratuity Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Gratuity Report';
                        RunObject = report "Gratuity Report";
                    }
                    action("Gratuity Contribution")
                    {
                        ApplicationArea = all;  
                        RunObject = Report "Gratuity Contribution";
                    }
                    action("NITA Report")
                    {
                        ApplicationArea = all;
                        Caption = 'NITA Report';
                        RunObject = report "NITA Report";
                    }
                    action("Pension Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Pension Report';
                        RunObject = report "Pension Report";
                    }
                    action("Pension Contribution")
                    {
                        ApplicationArea = all;
                        Caption = 'Pension Contribution';
                        RunObject = report "Pension Contribution";
                    }
                    action("Housing Levy")
                    {
                        ApplicationArea = all;
                        Caption = 'Housing Levy';
                        RunObject = report "Housing Levy";
                    }
                    action("Variance Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Variance Report';
                        RunObject = report "Payroll Variance";
                    }
                    action("Detailed Variance")
                    {
                        ApplicationArea = all;
                        Caption = 'Detailed Variance Report';
                        RunObject = report "Detailed Variance";
                        
                    }
                    action("Get Detailed Variance")
                    {
                        Visible = false;
                        ApplicationArea = all;
                        Caption = 'Get Detailed Variance';
                        RunObject = report "Get Detailed Variance";
                        
                    }
                    action("Payment Held")
                    {
                        ApplicationArea = all;
                        Caption = 'Payment Held';


                        RunObject = report "Payment Held";
                        
                    }
                    action("Fringe Benefit")
                    {
                        ApplicationArea = all;
                        Caption = 'Fringe Benefit';
                        RunObject = report "Fringe Benefit Tax";
                    }
                    action("Grant payroll Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Grant payroll Report';


                        RunObject = report "Grant Payroll Report";
                        
                    }
                    action("Payroll Grant Summary Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Grant Summary Report';


                        RunObject = report "Payroll Grant Summary Report";
                        
                    }
                    action("Payroll new transactions")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll New Transactions';


                        RunObject = report "Payroll New Transactions";
                        
                    }
                    action("payroll Changes")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll Changes';


                        RunObject = report "Payroll Changes";
                        
                    }
                    action("Payroll Deduction Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Deduction Report';


                        RunObject = report "Payroll Deduction Report";
                        
                    }
                }
            }
            group("Employee Benefits")
            {
                action("Loan Calculator")
                {
                    ApplicationArea = all;
                    Caption = 'Loan Calculator';
                    RunObject = page "Loan Calculator";
                }
                group("Salary Advance")
                {
                group("Advance Setups")
                {
                    action("Salary Advance Purpose")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Purpose';


                        RunObject = page "Imprest Purpose";
                        
                    }
                }
                group("Process")
                {
                    action("Salary Advance List")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance List';


                        RunObject = page "Salary Advance List";
                        
                    }
                    action("Salary Advance Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Pending Approval';


                        RunObject = page "Salary Advance Pending App";
                        
                    }
                    action("Approved Salary Advance List")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Salary Advance List';


                        RunObject = page "Approved Salary Advance";
                        
                    }
                }
                group("Advance reports")
                {
                    action("Advance Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Report';


                        RunObject = Report "Salary Advance Report";
                        
                    }
                }
                }
                group("Car Loan")
                {
                
                        action("Car Loan List")
                        {
                            ApplicationArea = all;
                            Caption = 'Open Car Loan List';
                            RunObject = page "Car Loan List";
                            RunPageLink = Status =const(Approved);
                        }
                        action("Car Loan Pending Approval")
                        {
                            ApplicationArea = all;
                            Caption = 'Car Loan Pending Approval';
                            RunObject = page "Car Loan List";
                            RunPageLink = Status =const("Pending Approval");
                            
                        }
                        action("Approved Car Loan List")
                        {
                            ApplicationArea = all;
                            Caption = 'Approved Car Loan List';
                            RunObject = page "Car Loan List";
                            RunPageLink = Status =const(Approved);
                            
                        }
                    
                }
                group(Mortage)
                {
                    action("Mortgage List")
                    {
                        ApplicationArea = all;
                        Caption = 'Open Mortgage List';
                        RunObject = page "Mortgage List";
                        RunPageLink = Status =const(Approved);
                    }
                    action("Mortgage Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Mortgage Pending Approval';
                        RunObject = page "Mortgage List";
                        RunPageLink = Status =const("Pending Approval");
                        
                    }
                    action("Approved Mortgage List")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Mortgage List';
                        RunObject = page "Mortgage List";
                        RunPageLink = Status =const(Approved);
                        
                    }
                }
            }
            group("Overtime Management")
            {
                Visible = false;
                group("Overtime Process")
                {
                    Caption = 'Process';
                    action("New Overtime List")
                    {
                        ApplicationArea = all;
                        Caption = 'New Overtime List';


                        RunObject = Page "Overtime List";
                        
                    }
                    action("Overtime Pending Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Pending Approval List';


                        RunObject = Page "Overtime List Pending Approval";
                        
                    }
                    action("Approved Overtime List")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Overtime List';
                        RunObject = Page "Approved Overtime List";
                        
                    }
                    action("Overtime Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Matrix';
                        RunObject = Page "Overtime Matrix";
                    }
                }
                group("Overtime Reports")
                {
                    action("Overtime Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Report';


                        RunObject = report "Overtime Report";
                        
                    }
                }
            }
            group("Grievance & Disciplinary Management")
            {
                Caption = 'Disciplinary Management';
                ToolTip = 'View the posting history for sales, shipments, and inventory.';
                group(Group32)
                {
                    Caption = 'Set Ups';
                    action("Action32")
                    {
                        ApplicationArea = all;
                        Caption = 'Type of Complaints';
                        Image = PostedOrder;
                        RunObject = Page "Type of Complaints";
                        
                    }
                    action("Action33")
                    {
                        ApplicationArea = all;
                        Caption = 'Code of Conduct';
                        Image = PostedOrder;
                        RunObject = Page "Code of Conduct";
                        
                    }
                    action("List of Offenses")
                    {
                        ApplicationArea = all;
                        Caption = 'List of Offenses';
                        Image = PostedOrder;
                        RunObject = Page "List of Offenses";
                        
                    }
                    action("Severity of Offenses")
                    {
                        ApplicationArea = all;
                        Caption = 'Severity of Offenses';
                        Image = PostedOrder;
                        RunObject = Page "Severity of Offenses";
                        
                    }
                    action("Severity of Complaints")
                    {
                        ApplicationArea = all;
                        Caption = 'Severity of Complaints';
                        Image = PostedOrder;
                        RunObject = Page "Severity of Complaints";
                        
                    }
                }
                group("Grievance Management")
                {
                    action("Grievance List")
                    {
                        ApplicationArea = all;
                        Caption = 'Grievance List';
                        Image = PostedOrder;
                        RunObject = Page "Grievance List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("HRO Grievance List")
                    {
                        ApplicationArea = all;
                        Caption = 'HRO Grievance List';
                        Image = PostedOrder;
                        RunObject = Page "HRO Grievance List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("HRM Grievance List")
                    {
                        ApplicationArea = all;
                        Caption = 'HRM Grievance List';
                        Image = PostedOrder;
                        RunObject = Page "HRM Grievance List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("HOH Grievance List")
                    {
                        ApplicationArea = all;
                        Caption = 'HOH Grievance List';
                        Image = PostedOrder;
                        RunObject = Page "HOH Grievance List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Closed Grievances List")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Grievances List';
                        Image = PostedOrder;
                        RunObject = Page "Closed Grievance List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    group("Grievances Reports")
                    {
                        action("Grievances Report")
                        {
                            ApplicationArea = all;
                            Caption = 'Grievances Report';
                            Image = Report;
                            RunObject = report "Grievances Cases";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                    }
                    group("Disciplinary Management")
                    {
                        action("Disciplinary case List")
                        {
                            ApplicationArea = all;
                            Caption = 'Disciplinary cases';
                            Image = PostedOrder;
                            RunObject = Page "Disciplinary Case List";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Closed Cases")
                        {
                            ApplicationArea = all;
                            Caption = 'Closed Cases';
                            Image = PostedOrder;
                            RunObject = Page "Closed Case List";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        group("Disciplinary Reports")
                        {
                            action("Disciplinary Cases")
                            {
                                ApplicationArea = all;
                                Caption = 'Disciplinary Cases';
                                Image = Report;
                                RunObject = report "Disciplinary Cases";
                                ToolTip = 'Open the list of posted sales credit memos.';
                            }
                        }
                    }
                }
            }
            group("Training Management")
            {
                Caption = 'Training Management';
                ToolTip = 'View the posting history for sales, shipments, and inventory.';
                group(Group432)
                {
                    Caption = 'Set Ups';
                    action("Action432")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Types';
                        Image = PostedOrder;
                        RunObject = Page "Training Types";
                        
                    }
                    action("Action433")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Sources';
                        Image = PostedOrder;
                        RunObject = Page "Training Sources";
                        
                    }
                    action("Action434")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Categories';
                        Image = PostedOrder;
                        RunObject = Page "Training Category";
                        
                    }
                    action("Action4351")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Need Categories';
                        Image = PostedOrder;
                        RunObject = Page "Training Need Categories";
                    }
                    action("Action444")
                    {
                        Visible = false;
                        ApplicationArea = all;
                        Caption = 'Nature of Trainings';
                        Image = PostedOrder;
                        RunObject = Page "Nature of Trainings";
                        
                    }
                    action("Action445")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Costs';
                        Image = PostedOrder;
                        RunObject = Page "Training Costs";
                        
                    }
                    action("Training Cost Setup")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Cost Setup';
                        Image = PostedOrder;
                        RunObject = Page "Training Cost Setup";
                        
                    }
                    action("Action446")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Recommendations';
                        Image = PostedOrder;
                        RunObject = Page "Training Recomendations";
                        
                    }
                    action("Action447")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Calender';
                        Image = PostedOrder;
                        RunObject = Page "Training Calender List";
                        
                    }
                      action("Action448")
                    {
                        ApplicationArea = all;
                        Caption = 'HR Trainers';
                        Image = PostedOrder;
                        RunObject = Page "Hr Trainers";
                    }
                    action("Nature of Trainings")
                    {
                        ApplicationArea = All;
                        Image = Translation;
                        RunObject = Page "Nature of Trainings";
                    }
                }
                group("Action435")
                {
                    Caption = 'Process';
                  
                    action("Academic Training")
                    {
                        Visible =false;
                        ApplicationArea = all;
                        Caption = 'Academic Training';
                        Image = PostedOrder;
                        RunObject = Page "Academic Training";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Group Trainings")
                    {
                        //Visible =false;
                        ApplicationArea = all;
                        Caption = 'Group Trainings';
                        Image = PostedOrder;
                        RunObject = Page "Group Trainings";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action465)
                    {
                        Visible =false;
                        ApplicationArea = all;
                        Caption = 'Programm Trainings';
                        Image = PostedOrder;
                        RunObject = Page "Program Trainings";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Training Needs")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Needs';
                        Image = PostedOrder;
                        RunObject = Page "Training Needs";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Training Applications")
                    {
                        Visible =false;
                        ApplicationArea = all;
                        Caption = 'Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Training Application List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                      action("Training Plans")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Plans';
                        Image = Planning;
                        RunObject = Page "Training Plans";
                      
                    }
                    action("Training plans pend Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Plans Pending Approval';
                        Image = PostedOrder;
                        RunObject = Page "Training Plans Pend Approval";
                    }
                    action("Approved Training Plans")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Training Plans';
                        Image = Planning;
                        RunObject = Page "Approved Training Plans";
                    }
                    action("Training Plan List")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Plan List';
                        Image = Planning;
                        RunObject = Page "Training Plan List";
                    }
                    action("Training Application List")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Application List';
                        Image = PostedOrder;
                        RunObject = Page "Training Application List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Training Applications Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Applications Pending Approval';
                        Image = PostedOrder;
                        RunObject = Page "Training Applications PA";
                        ToolTip = 'Open the list of posted sales credit memos.';
                        //Visible =false;
                    }
                    action("Approved Training Applications")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Approved Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                       // Visible =false;
                    }
                    action("Supervisor One Training Applications")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Line Man.Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                        Visible =false;
                    }
                    action("HRO Training Applications")
                    {
                        Visible =false;
                        ApplicationArea = all;
                        Caption = 'HRO Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "HRO Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Closed Training Applications")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Closed Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Training Evaluations")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Evaluations';
                        Image = PostedOrder;
                        RunObject = Page "Training Evaluations";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    group("Training Reports")
                    {
                        action("Training Expenditure")
                        {
                            ApplicationArea = all;
                            Caption = 'Training Expenditure';
                            Image = Report;
                            RunObject = report "Training Expenditures";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Training Applications Report")
                        {
                            ApplicationArea = all;
                            Caption = 'Training Applications Report';
                            Image = Report;
                            RunObject = report "Training Applications";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Training Needs Report")
                        {
                            ApplicationArea = all;
                            Caption = 'Training Needs Report';
                            Image = Report;
                            RunObject = report "Training Needs";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                    }
                }
            }
            group("Induction Management")
            {
                Caption = 'Induction Management';
                ToolTip = 'View the posting history for sales, shipments, and inventory.';
                group(Group132)
                {
                    Caption = 'Set Ups';
                    action("Action132")
                    {
                        ApplicationArea = all;
                        Caption = 'Induction Departments';
                        Image = PostedOrder;
                        RunObject = Page "Induction Departments";
                        
                    }
                    action("Action133")
                    {
                        ApplicationArea = all;
                        Caption = 'Induction Questions';
                        Image = PostedOrder;
                        RunObject = Page "Induction Questions";
                        
                    }
                    action("Action134")
                    {
                        ApplicationArea = all;
                        Caption = 'Induction Calender';
                        Image = PostedOrder;
                        RunObject = Page "Induction Calender";
                        
                    }
                }
                group("Individual Induction")
                {
                    action("Employee Induction")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Induction';
                        Image = PostedOrder;
                        RunObject = Page "Employee Induction List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Employee Induction Inductor List")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Induction Inductor List';
                        Image = PostedOrder;
                        RunObject = Page "Employee Induction List-HOD";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Employee Induction Question List")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Induction Question List';
                        Image = PostedOrder;
                        RunObject = Page "Employee Induction List Quiz";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Induction List Question Accessment")
                    {
                        ApplicationArea = all;
                        Caption = 'HOH Grievance List';
                        Image = PostedOrder;
                        RunObject = Page "Employee Induction List Quiz H";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Closed Inductions")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Inductions';
                        Image = PostedOrder;
                        RunObject = Page "Employee Induction List Quiz C";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    group("Periodic Induction")
                    {
                        action("Periodic Induction List")
                        {
                            ApplicationArea = all;
                            Caption = 'Periodic Induction List';
                            Image = PostedOrder;
                            RunObject = Page "Periodic Induction List";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Periodic Induction Inductor List")
                        {
                            ApplicationArea = all;
                            Caption = 'Periodic Induction Inductor List';
                            Image = PostedOrder;
                            RunObject = Page "Periodic Induction List-HOD";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Periodic Induction Question List")
                        {
                            ApplicationArea = all;
                            Caption = 'Periodic Induction Question List';
                            Image = PostedOrder;
                            RunObject = Page "Periodic Induction List Quiz";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Periodic List Question Accessment")
                        {
                            ApplicationArea = all;
                            Caption = 'Periodic List Question Accessment';
                            Image = PostedOrder;
                            RunObject = Page "Periodic Induction List Quiz H";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                        action("Closed Periodic Inductions")
                        {
                            ApplicationArea = all;
                            Caption = 'Closed Periodic Inductions';
                            Image = PostedOrder;
                            RunObject = Page "Periodic Induction List Quiz C";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                    }

                    group("Induction Reports")
                    {
                        action("Induction Status")
                        {
                            ApplicationArea = all;
                            Caption = 'Induction Status';
                            Image = Report;
                            RunObject = report "Induction Status";
                            ToolTip = 'Open the list of posted sales credit memos.';
                        }
                    }
                }
            }
            group("Periodic Activities")
            {
                Caption = 'Periodic Activities';
                action("Request to Approve")
                {
                    ApplicationArea = all;
                    Caption = 'Request to Approve';
                    Image = Process;
                    RunObject = page "Requests to Approve";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Approval Requests")
                {
                    ApplicationArea = all;
                    Caption = 'Approval Requests';
                    Image = Process;
                    RunObject = page "Approval Request Entries";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Staff Mail List")
                {
                    ApplicationArea = all;
                    Caption = 'Staff Mail List';
                    Image = Process;
                    RunObject = page "Staff Mail List";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Medical Dependants Sheet")
                {
                    ApplicationArea = all;
                    Caption = 'Medical Dependants Sheet';
                    Image = Process;
                    RunObject = report "Medical Dependants Sheet";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Report Receivers")
                {
                    ApplicationArea = all;
                    Caption = 'Report Receivers';
                    Image = Process;
                    RunObject = page "Report Receivers";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Send Leavers and Joiners")
                {
                    ApplicationArea = all;
                    Caption = 'Send Leavers and Joiners';
                    Image = Process;
                    RunObject = report "Send Leavers and Joiners";
                   // ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Hr Trainers")
                {
                    ApplicationArea = all;
                    Caption = 'Hr Trainers';
                    Image = Process;
                    RunObject = page "Hr Trainers";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Hr Notification Setup")
                {
                    ApplicationArea = all;
                    Caption = 'Hr Notification Setup';
                    Image = Process;
                    RunObject = page "Hr Notification Setup";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Hr General Setup")
                {
                    ApplicationArea = all;
                    Caption = 'Hr General Setup';
                    Image = Process;
                    RunObject = page "Human Resources Setup";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Dimensions")
                {
                    ApplicationArea = all;
                    Caption = 'Dimensions';
                    Image = Process;
                    RunObject = page "Dimension Values C";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
            }
            group("Employee Separation")
            {
                Caption = 'Employee Separation';
                group("Group444")
                {
                    Caption = 'Setups';
                    action(Action555)
                    {
                        ApplicationArea = all;
                        Caption = 'Exit Interviews';
                        Image = Process;
                        RunObject = page "Exit Quiz List";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action556)
                    {
                        ApplicationArea = all;
                        Caption = 'Lab Items';
                        Image = Process;
                        RunObject = page "Lab Items";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action557)
                    {
                        ApplicationArea = all;
                        Caption = 'Clearing Staff';
                        Image = Process;
                        RunObject = page "Clearing Staff";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action558)
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Exit Questions';
                        Image = Process;
                        RunObject = page "Employee Exit Questions";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action568)
                    {
                        ApplicationArea = all;
                        Caption = 'Exit Reasons';
                        Image = Process;
                        RunObject = page "Exit Reasons";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                }
                group(group777)
                {
                    Caption = 'Process';
                    action(Action758)
                    {
                        ApplicationArea = all;
                        Caption = 'New Exit Requests';
                        Image = Process;
                        RunObject = page "Employee Exit";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action768)
                    {
                        ApplicationArea = all;
                        Caption = 'Exit Requests Pending Approval';
                        Image = Process;
                        RunObject = page "Employee Exit PA";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action778)
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Exit Requests';
                        Image = Process;
                        RunObject = page "Approved Employee Exit";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action788)
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Exit Requests';
                        Image = Process;
                        RunObject = page "Nullified Employee Exit";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action798)
                    {
                        ApplicationArea = all;
                        Caption = 'Clearance Forms';
                        Image = Process;
                        RunObject = page "Clearance Forms";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action799)
                    {
                        ApplicationArea = all;
                        Caption = 'Cleared Forms';
                        Image = Process;
                        RunObject = page "Cleared Forms";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action789)
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Forms';
                        Image = Process;
                        RunObject = page "Nullified Forms";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                }
                group(group789)
                {
                    Caption = 'Separation Reports';
                    action(action888)
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Exits';
                        Image = Process;
                        RunObject = report "Employee Exit";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(action898)
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Serving Notice';
                        Image = Process;
                        RunObject = report "Employee Serving Notice";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                }
            }
            group("Succession Planing")
            {
                group(group657)
                {
                    Caption = 'Set Up';
                    action(Action657)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession Calender';
                        Image = Process;
                        RunObject = page "Succession Calender List";
                        ToolTip = 'Succession Calender';
                    }
                    action(Action658)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession Evaluation Questions';
                        Image = Process;
                        RunObject = page "Succcession Evaluation Quiz";
                        ToolTip = 'Succession Calender';
                    }
                }
                group(group659)
                {
                    caption = 'Process';
                    action(Action660)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession List';
                        Image = Process;
                        RunObject = page "Succession List";
                        ToolTip = 'Succession Calender';
                    }
                    action(Action661)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession List';
                        Image = Process;
                        RunObject = page "Succession Acceptance Entries";
                        ToolTip = 'Succession Calender';
                    }
                    action(Action662)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession Evaluation List';
                        Image = Process;
                        RunObject = page "Succession Evaluation List";
                        ToolTip = 'Succession Calender';
                    }
                    action(Action663)
                    {
                        ApplicationArea = all;
                        Caption = 'Succession Evaluator List';
                        Image = Process;
                        RunObject = page "Succession Evaluation List E";
                        ToolTip = 'Succession Calender';
                    }
                }
            }
            group("Committee Management")
            {
                action("Committee List")
                {
                    ApplicationArea = all;
                    Caption = 'Open Committees';
                    Image = Process;
                    RunObject = page Committees;
                    RunPageLink = "Approval Status" = const(Open);
                }
                action("Committes Pending Approval")
                {
                    ApplicationArea = all;
                    Caption = 'Committees Pending Approval';
                    Image = Process;
                    RunObject = page Committees;
                    RunPageLink = "Approval Status" = const("Pending Approval");
                }
                action("Approved Committees")
                {
                    ApplicationArea = all;
                    Caption = 'Approved Committees';
                    Image = Process;
                    RunObject = page Committees;
                    RunPageLink = "Approval Status" = const(Approved);
                }
            }
        }
        area(Reporting)
        {
            group(EmployeeReports)
            {
                action("Employes Gender")
                {
                    ApplicationArea = all;
                    RunObject = Report "Employee Gender Analysis";

                }
              
            }
        }
    }
}


