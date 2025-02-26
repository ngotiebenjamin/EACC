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
            part(Control1905989608; "Active Grants")
            {
                //AccessByPermission = TableData "Donor List" = R;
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
                Visible = true;
            }

            part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            {
                ApplicationArea = all;
            }
#if not CLEAN21
            part(Control13; "Power BI Report Spinner Part")
            {
                ApplicationArea = all;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by PowerBIEmbeddedReportPart';
                Visible = false;
                ObsoleteTag = '21.0';
            }
#endif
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
                        RunObject = Page Dimensions;  
                    }
            action("Portal Approvals")
            {
                Caption = 'Portal Approval Requests';
                RunObject = page "Portal Approvals";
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
                    Caption = 'Inactive Contract Employees';
                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const(Inactive), "Nature Of Employment" = const(contract);
                }
                action("Terminated Employees List")
                {
                    ApplicationArea = all;
                    Caption = 'Terminated Contract Employees';
                    RunObject = Page "Employee List";
                    RunPageLink = "Employee Status" = const(Terminated), "Nature Of Employment" = const(contract);
                }
                action("Expetriates")
                {
                    ApplicationArea = all;
                    Caption = 'Expetriates';


                    RunObject = Page "Expetriate List";
                    RunPageLink = "Employee Status" = const(active);
                    ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                }
                action("Arch Employees")
                {
                    ApplicationArea = all;
                    Caption = 'Arch Employees';


                    RunObject = Page "Arch Employee List";
                    RunPageLink = "Employee Status" = const(active);
                    ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                }
                action("Part-Time Employees")
                {
                    ApplicationArea = all;
                    Caption = 'Part-Time Employees';


                    RunObject = Page "Part-Time List";
                    RunPageLink = "Employee Status" = const(active);
                    ToolTip = 'Record your agreements with customers to sell certain products on certain delivery and payment terms. Sales orders, unlike sales invoices, allow you to ship partially, deliver directly from your vendor to your customer, initiate warehouse handling, and print various customer-facing documents. Sales invoicing is integrated in the sales order process.';
                }
                action("Employee Change Request")
                {
                    ApplicationArea = all;
                    Caption = 'Employee Change Requests';


                    RunObject = Page "Employee Change Request";
                    RunPageLink = "Approval Status" = const(New);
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
                }
                group("Job Setups")
                {
                    Caption = 'Setups';
                    
                    action(Locations)
                    {
                       ApplicationArea = all;
                        Caption = 'Locations';
                        RunObject = Page "Dimension Value List"; 
                        RunPageLink = "Global Dimension No." =const(5);
                    }
                    action("Sitting Locations")
                    {
                        ApplicationArea = all;
                        Caption = 'Sitting Locations';
                        RunObject = Page "Stting Locations";
                    }
                }

            }
            group(Action150)
            {
                Caption = 'Employee Recruitment';
                ToolTip = 'Manage physical or service-type items that you trade in by setting up item cards with rules for pricing, costing, planning, reservation, and tracking. Set up storage places or warehouses and how to transfer between such locations. Count, adjust, reclassify, or revalue inventory.';
                action("Job Applicant Profiles")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicant Profiles';
                    Image = Item;


                    RunObject = Page "Job Applicant Profile";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Shortlisting Committee")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisting Committee';
                    Image = Item;


                    RunObject = Page "Shortlisting Commitee";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Job Applications")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applications';
                    Image = Item;


                    RunObject = Page "Job Application List";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Long Listed Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Long Listed Applicants';
                    Image = Item;


                    RunObject = Page "Long List Job Applicants";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Unsuccessful Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Unsuccessful Job Applicants';
                    Image = Item;


                    RunObject = Page "Unsuccessful Job Applicants";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Shortlisted Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisted Applicants';
                    Image = Item;


                    RunObject = Page "ShortListed Job Applicants";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Interview List")
                {
                    ApplicationArea = all;
                    Caption = 'Interview List';
                    Image = Item;


                    RunObject = Page "Interview List";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Interviewing Commitee")
                {
                    ApplicationArea = all;
                    Caption = 'Interviewing Commitee';
                    Image = Item;


                    RunObject = Page "Interviewing Commitee";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Applicants Invited for Interview")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Invited for Interview';
                    Image = Item;


                    RunObject = Page "Aplcts Invited For Interview";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Applicants Sent Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Sent Regret Letter';
                    Image = Item;


                    RunObject = Page "Applicants Sent Regret Letter";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Applicants Offer Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Offer Letter';
                    Image = Item;


                    RunObject = Page "Applicants Sent Offer Letter";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                    action("Applicants Reserved")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Reserved';
                    Image = Item;


                    RunObject = Page "Reserved Applicants";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action("Job Applicants Employeed")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicants Employeed';
                    Image = Item;


                    RunObject = Page "Employed Job Applicants";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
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
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
                }
                action(Action100)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Recall Applications';
                    Image = Item;


                    RunObject = Page "Leave Recall List";
                    ToolTip = 'View or edit detailed information for the products that you trade in. The item card can be of type Inventory or Service to specify if the item is a physical unit or a labor time unit. Here you also define if items in inventory or on incoming orders are automatically reserved for outbound documents and whether order tracking links are created between demand and supply to reflect planning actions.';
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
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Leave Types")
                    {
                        ApplicationArea = all;
                        Caption = 'Leave Types';


                        RunObject = Page "Leave Types Setup";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';

                    }
                    action("Leave Calender")
                    {
                        ApplicationArea = all;
                        Caption = 'Leave Calender';


                        RunObject = Page "HR Leave Calendar List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';

                    }
                    group("Leave Reports")
                    {
                        action("Leave Balances")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Balances';


                            RunObject = report "Leave Balances";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Leave Liability")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Liability';


                            RunObject = report "Leave Liability";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Leave Application History")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Reports';


                            RunObject = report "Leave Application History";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Annual Leave Balances")
                        {
                            ApplicationArea = all;
                            Caption = 'Annual Leave Balances';


                            RunObject = report "Annual Leave Balances";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Leave Days Dropped")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Days Dropped';


                            RunObject = report "Leave Days Dropped";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Leave Plan Schedule")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Plan Schedule';


                            RunObject = report "Leave Plan Schedule";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Monthly Leave Application History")
                        {
                            ApplicationArea = all;
                            Caption = 'Monthly Leave Application History';


                            RunObject = report "Monthly Leave Apps History";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                        }
                        action("Leave Utilization Report")
                        {
                            ApplicationArea = all;
                            Caption = 'Leave Utilization Report"';


                            RunObject = report "Leave Utilization Report";
                            ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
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
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Appraisal ratings")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal ratings';


                        RunObject = page "Appraisal Ratings";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Appraisal Calender")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisal Calender';


                        RunObject = page "Appraisal Calender";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Competence Categories")
                    {
                        ApplicationArea = all;
                        Caption = 'Competence Categories';


                        RunObject = page "Competence Categories";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Competence Behaviours")
                    {
                        ApplicationArea = all;
                        Caption = 'Competence Behaviours';


                        RunObject = page "Competence Categoreis Behavior";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }

                }
                group("Annual Appraisal")
                {
                    action("Objective Setting List")
                    {
                        ApplicationArea = all;
                        Caption = 'Objective Setting List';


                        RunObject = page "Objective Setting  List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Line Manager Objective List")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective List';


                        RunObject = page "Line Manager obj. List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overview Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Overview Objective Approval List';


                        RunObject = page "Overview Manager obj. List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Mid Year Appraisee List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Appraisee List';


                        RunObject = page "MY Appraisee List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Mid Year Line Manager List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Line Manager List';


                        RunObject = page "MY Supervisor List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Mid Year Agreement List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Agreement List';


                        RunObject = page "MY Agreement List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Mid Year Overview List")
                    {
                        ApplicationArea = all;
                        Caption = 'Mid Year Overview List';


                        RunObject = page "MY Overview List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("End Year Appraisee List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Appraisee List';


                        RunObject = page "EY Appraisee List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("End Year Line Manager List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Line Manager List';


                        RunObject = page "EY Supervisor List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }

                    action("End Year Agreement List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Agreement List';


                        RunObject = page "EY Agreement  List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("End Year Overview List")
                    {
                        ApplicationArea = all;
                        Caption = 'End Year Overview List';


                        RunObject = page "EY Overview List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Closed Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal List';


                        RunObject = page "Closed Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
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
                        Caption = 'Objective Setting List';


                        RunObject = page "Sh Objective Setting  List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Line Manager Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective Approval List';


                        RunObject = page "Sh Line Manager obj. List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overview Manager Objective Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Overview Manager Objective Approval List';


                        RunObject = page "Sh Overview Manager obj. List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Appraisee Appraisal List")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal List';


                        RunObject = page "Sh Appraisee List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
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
                        Caption = 'Overview Appraisal List';
                        RunObject = page "Sh Overview List";
                    }
                    action("Closed Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisals';


                        RunObject = page "Sh Closed Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Short Term Nullified Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';


                        RunObject = page "Sh Nullified Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }

                }
                group("Probation Appraisal")
                {
                    action("Appraisee Objective Setting")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Objective Setting List';


                        RunObject = page "NE Objective Setting  List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Line Manager Objective Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Objective Approval';


                        RunObject = page "NE Line Manager obj. List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overview Manager Objective Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Overview Manager Objective Approval';


                        RunObject = page "NE Overview List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Appraisee Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal';


                        RunObject = page "NE Appraisee List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Line Manager Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Appraisal List';


                        RunObject = page "NE Supervisor List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overview Appraisal Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Overview Appraisal Approval';


                        RunObject = page "NE Overview List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Closed Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal';


                        RunObject = page "NE Closed Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Nullified Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';


                        RunObject = page "NE Nullified Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Perfomance Improvement Appraisal")
                {
                    action("PIP Appraisee Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Appraisee Appraisal';


                        RunObject = page "PIP Appraisee List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("PIP Line Manager Appraisal")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Appraisal List';


                        RunObject = page "PIP Supervisor List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("PIP Overview Appraisal Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Overview Appraisal Approval';


                        RunObject = page "PIP Overview List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("PIP Closed Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Closed Appraisal';


                        RunObject = page "PIP Closed Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("PIP Nullified Probation Appraisals")
                    {
                        ApplicationArea = all;
                        Caption = 'Nullified Appraisals';
                        RunObject = page "PIP Nullified Appraisal";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Appraisal Reports")
                {
                    Caption = 'Reports';
                    action("Employee Eligible for 1 point")
                    {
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
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Payroll Setups")
                {
                    action("Payroll Transactions Code")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll Transactions Codes';


                        RunObject = page "Payroll Transaction Codes";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("NHIF Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'NHIF Matrix';


                        RunObject = page "NHIF Matrix";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Paye Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Paye Matrix';


                        RunObject = page "PAYE Matrix";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Rates & Ceillings")
                    {
                        ApplicationArea = all;
                        Caption = 'Rates & Ceillings';


                        RunObject = page "Payroll Rates & Ceillings";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("NSSF Setup")
                    {
                        ApplicationArea = all;
                        Caption = 'NSSF Setup';


                        RunObject = page "Payroll NSSF";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Scales")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Scales';


                        RunObject = page "Employee Payroll Scales";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Posting Groups")
                    {
                        ApplicationArea = all;
                        Caption = 'Employee Posting Groups';


                        RunObject = page "Employee Posting Groups";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Historical Paye Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Historical Paye Matrix';


                        RunObject = page "Historcal Paye Matrix";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Historical Data")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Historical Data';


                        RunObject = page "Payroll Historical Data";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Covid Paye Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Covid Paye Matrix';


                        RunObject = page "Covid PAYE Matrix";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Periodic Activies")
                {
                    action("P9 Years")
                    {
                        ApplicationArea = all;
                        Caption = 'P9 Years';


                        RunObject = page "p9 Years";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Periods")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Periods';


                        RunObject = page "Payroll Periods";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("P10 File")
                    {
                        ApplicationArea = all;
                        Caption = 'p10 File';


                        RunObject = report "Generate P10 File";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("EFT File")
                    {
                        ApplicationArea = all;
                        Caption = 'EFT File';


                        RunObject = report "Create EFT File";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Historical Data")
                    {
                        ApplicationArea = all;
                        Caption = 'Historical Data';
                        RunObject = page "Payroll period trans list";
                        ToolTip = 'View or edit the codes for item charges that yo ';
                    }
                    action("Salary increment")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary increment';
                        RunObject = report "Salary Increment";
                    }
                }
                group("Payroll Reports")
                {
                    action("Payroll Deductions Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Deductions Report';


                        RunObject = report "Payroll Deductions Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Individual Deductions")
                    {
                        ApplicationArea = all;
                        Caption = 'Individual Deductions';


                        RunObject = report "Payroll Deductions";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Income Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Income Report';


                        RunObject = report "Payroll Allowances";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Individual Allowance")
                    {
                        ApplicationArea = all;
                        Caption = 'Individual Allowance';


                        RunObject = report "Create EFT File";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Company Deductions")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Company Deductions';


                        RunObject = report "Payroll Company Deductions";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("NSSF Report")
                    {
                        ApplicationArea = all;
                        Caption = 'NSSF Report';


                        RunObject = report "NSSF Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("NHIF Report")
                    {
                        ApplicationArea = all;
                        Caption = 'NHIF Report';


                        RunObject = report "NHIF Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("PAYE Report")
                    {
                        ApplicationArea = all;
                        Caption = 'PAYE Report';


                        RunObject = report "Payroll Paye Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Net Pay Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Net Pay Report';


                        RunObject = report "Net Pay";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Summary Company")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Company';


                        RunObject = report "Payroll Company Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Summary Breakdown")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Breakdown';


                        RunObject = report "Payroll Summary Break Down";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Summary Standard")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Summary Standard';


                        RunObject = report "Payroll Summary Standard";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("P9")
                    {
                        ApplicationArea = all;
                        Caption = 'P9';


                        RunObject = report "P9 Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Less than a third")
                    {
                        ApplicationArea = all;
                        Caption = 'Less than a third';


                        RunObject = report "Create EFT File";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Gratuity Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Gratuity Report';


                        RunObject = report "Gratuity Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Pension Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Pension Report';


                        RunObject = report "Pension Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Variance Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Variance Report';


                        RunObject = report "Payroll Variance";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Get Detailed Variance")
                    {
                        ApplicationArea = all;
                        Caption = 'Get Detailed Variance';


                        RunObject = report "Get Detailed Variance";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payment Held")
                    {
                        ApplicationArea = all;
                        Caption = 'Payment Held';


                        RunObject = report "Payment Held";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Grant payroll Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Grant payroll Report';


                        RunObject = report "Grant Payroll Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Grant Summary Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Grant Summary Report';


                        RunObject = report "Payroll Grant Summary Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll new transactions")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll New Transactions';


                        RunObject = report "Payroll New Transactions";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("payroll Changes")
                    {
                        ApplicationArea = all;
                        Caption = 'payroll Changes';


                        RunObject = report "Payroll Changes";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Payroll Deduction Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Payroll Deduction Report';


                        RunObject = report "Payroll Deduction Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
            }
            group("Salary Advance Management")
            {
                group("Advance Setups")
                {
                    action("Salary Advance Purpose")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Purpose';


                        RunObject = page "Imprest Purpose";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Process")
                {
                    action("Salary Advance List")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance List';


                        RunObject = page "Salary Advance List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Salary Advance Pending Approval")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Pending Approval';


                        RunObject = page "Salary Advance Pending App";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Approved Salary Advance List")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Salary Advance List';


                        RunObject = page "Approved Salary Advance";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
                group("Advance reports")
                {
                    action("Advance Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Salary Advance Report';


                        RunObject = Report "Salary Advance Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                }
            }
            group("Overtime Management")
            {
                group("Overtime Process")
                {
                    Caption = 'Process';
                    action("New Overtime List")
                    {
                        ApplicationArea = all;
                        Caption = 'New Overtime List';


                        RunObject = Page "Overtime List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overtime Pending Approval List")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Pending Approval List';


                        RunObject = Page "Overtime List Pending Approval";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Approved Overtime List")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Overtime List';
                        RunObject = Page "Approved Overtime List";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
                    }
                    action("Overtime Matrix")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Matrix';
                        RunObject = Page Overtime;
                    }
                }
                group("Overtime Reports")
                {
                    action("Overtime Report")
                    {
                        ApplicationArea = all;
                        Caption = 'Overtime Report';


                        RunObject = report "Overtime Report";
                        ToolTip = 'View or edit the codes for item charges that you can assign to purchase and sales transactions to include any added costs, such as freight, physical handling, and insurance that you incur when purchasing or selling items. This is important to ensure correct inventory valuation. For purchases, the landed cost of a purchased item consists of the vendor''s purchase price and all additional direct item charges that can be assigned to individual receipts or return shipments. For sales, knowing the cost of shipping sold items can be as vital to your company as knowing the landed cost of purchased items.';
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
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action33")
                    {
                        ApplicationArea = all;
                        Caption = 'Code of Conduct';
                        Image = PostedOrder;
                        RunObject = Page "Code of Conduct";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("List of Offenses")
                    {
                        ApplicationArea = all;
                        Caption = 'List of Offenses';
                        Image = PostedOrder;
                        RunObject = Page "List of Offenses";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Severity of Offenses")
                    {
                        ApplicationArea = all;
                        Caption = 'Severity of Offenses';
                        Image = PostedOrder;
                        RunObject = Page "Severity of Offenses";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Severity of Complaints")
                    {
                        ApplicationArea = all;
                        Caption = 'Severity of Complaints';
                        Image = PostedOrder;
                        RunObject = Page "Severity of Complaints";
                        ToolTip = 'Open the list of posted sales invoices.';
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
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action433")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Sources';
                        Image = PostedOrder;
                        RunObject = Page "Training Sources";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action434")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Categories';
                        Image = PostedOrder;
                        RunObject = Page "Training Category";
                        ToolTip = 'Open the list of posted sales invoices.';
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
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action445")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Costs';
                        Image = PostedOrder;
                        RunObject = Page "Training Costs";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action446")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Recommendations';
                        Image = PostedOrder;
                        RunObject = Page "Training Recomendations";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action447")
                    {
                        ApplicationArea = all;
                        Caption = 'Training Calender';
                        Image = PostedOrder;
                        RunObject = Page "Training Calender List";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                      action("Action448")
                    {
                        ApplicationArea = all;
                        Caption = 'HR Trainers';
                        Image = PostedOrder;
                        RunObject = Page "Hr Trainers";
                    }
                }
                group("Action435")
                {
                    Caption = 'Process';
                    action("Academic Training")
                    {
                        ApplicationArea = all;
                        Caption = 'Academic Training';
                        Image = PostedOrder;
                        RunObject = Page "Academic Training";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Group Trainings")
                    {
                        ApplicationArea = all;
                        Caption = 'Group Trainings';
                        Image = PostedOrder;
                        RunObject = Page "Group Trainings";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action(Action465)
                    {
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
                        ApplicationArea = all;
                        Caption = 'Training Applications';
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
                    }
                    action("Approved Training Applications")
                    {
                        ApplicationArea = all;
                        Caption = 'Approved Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Approved Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("Line Manager Training Applications")
                    {
                        ApplicationArea = all;
                        Caption = 'Line Manager Training Applications';
                        Image = PostedOrder;
                        RunObject = Page "Line Man.Training Applications";
                        ToolTip = 'Open the list of posted sales credit memos.';
                    }
                    action("HRO Training Applications")
                    {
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
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action133")
                    {
                        ApplicationArea = all;
                        Caption = 'Induction Questions';
                        Image = PostedOrder;
                        RunObject = Page "Induction Questions";
                        ToolTip = 'Open the list of posted sales invoices.';
                    }
                    action("Action134")
                    {
                        ApplicationArea = all;
                        Caption = 'Induction Calender';
                        Image = PostedOrder;
                        RunObject = Page "Induction Calender";
                        ToolTip = 'Open the list of posted sales invoices.';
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
        }
    }
}


