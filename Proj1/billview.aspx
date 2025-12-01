<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="billview.aspx.cs" Inherits="Proj1.billview" %>



<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bill View</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f8ff; /* very pale blue */
            margin: 0;
            padding: 20px;
        }

        .section {
            background-color: #e6f2ff; /* pale pastel blue */
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }

        .section h2 {
            margin-top: 0;
            color: #1e3d73;
            font-family: 'Verdana', sans-serif;
            border-bottom: 2px solid #b3d1ff;
            padding-bottom: 8px;
        }

        .label-caption {
            font-weight: bold;
            color: #2a5d9f;
            width: 150px;
            display: inline-block;
        }

        .customer-details {
            margin-bottom: 20px;
        }

        .customer-details div {
            margin-bottom: 10px;
        }

        .grid-container {
            margin-top: 20px;
        }

        .bill-table {
            width: 100%;
            border-collapse: collapse;
        }

        .bill-table th, .bill-table td {
            padding: 10px 12px;
            border: 1px solid #dcdcdc;
            text-align: center;
        }

        .bill-table th {
            background-color: #cce0ff; /* slightly darker pale blue */
            color: #1e3d73;
        }

        .bill-table tr:hover {
            background-color: #f5faff;
        }

        .grand-total {
            text-align: right;
            margin-top: 10px;
            font-size: 18px;
            font-weight: bold;
            color: #2a5d9f;
        }

        .btn-print {
            background-color: #4da6ff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn-print:hover {
            background-color: #3399ff;
        }

        .auto-style1 {
            width: 100%;
            border-collapse: collapse;
            margin-top: 0px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="section customer-details">
            <h2>Customer Details</h2>
            <div>
                <span class="label-caption"><asp:Label ID="Label1" runat="server" Text="Customer Details"></asp:Label></span>
            </div>
            <div>
                <span class="label-caption"><asp:Label ID="Label2" runat="server" Text="Name"></asp:Label></span>
                <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
            </div>
            <div>
                <span class="label-caption"><asp:Label ID="Label3" runat="server" Text="Email"></asp:Label></span>
                <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
            </div>
            <div>
                <span class="label-caption"><asp:Label ID="Label4" runat="server" Text="Address"></asp:Label></span>
                <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
            </div>
            <div>
                <span class="label-caption"><asp:Label ID="Label5" runat="server" Text="Phone"></asp:Label></span>
                <asp:Label ID="Label9" runat="server" Text="Label"></asp:Label>
            </div>
        </div>

        <div class="section grid-container">
            <h2>Bill / Product Details</h2>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="auto-style1">
                <Columns>
                    <asp:BoundField DataField="Product_Name" HeaderText="Product Name" />
                    <asp:BoundField DataField="Product_Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
                </Columns>
            </asp:GridView>

            <div class="grand-total">
                <asp:Label ID="Label11" runat="server" Text="Grand Total"></asp:Label>
                &nbsp;
                <asp:Label ID="Label10" runat="server" Text="Label"></asp:Label>
            </div>

            <div style="text-align:right; margin-top:20px;">
                <asp:Button ID="Button1" runat="server" Text="PRINT BILL" CssClass="btn-print" PostBackUrl="~/Accounts.aspx" />
            </div>
        </div>
    </form>
</body>
</html>