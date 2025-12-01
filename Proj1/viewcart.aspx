<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewcart.aspx.cs" Inherits="Proj1.viewcart" %>



<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Cart</title>
    <style type="text/css">
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f0f8ff; /* Very pale blue background */
            margin: 0;
            padding: 20px;
        }

        .cart-container {
            max-width: 900px;
            margin: auto;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #2a5d9f;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .cart-table th, .cart-table td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #dcdcdc;
        }

        .cart-table th {
            background-color: #d6e4f0;
            color: #1e3d73;
            font-weight: 600;
        }

        .cart-table tr:hover {
            background-color: #f5faff;
        }

        .cart-table img {
            width: 100px;
            height: auto;
            border-radius: 8px;
        }

        .btn {
            background-color: #4da6ff;
            color: #fff;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #3399ff;
        }

        .action-buttons a, .action-buttons .asp-linkbutton {
            text-decoration: none;
            margin: 0 5px;
            color: white;
            padding: 6px 12px;
            border-radius: 6px;
            background-color: #4da6ff;
            display: inline-block;
            transition: 0.3s;
        }

        .action-buttons a:hover, .action-buttons .asp-linkbutton:hover {
            background-color: #3399ff;
        }

        .label-style {
            color: #2a5d9f;
            font-weight: bold;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cart-container">
            <h2>Your Shopping Cart</h2>

            <table class="cart-table">
                <tr>
                    <td>
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                            OnRowDeleting="GridView1_RowDeleting" 
                            OnRowEditing="GridView1_RowEditing" 
                            OnRowUpdating="GridView1_RowUpdating" 
                            DataKeyNames="Cart_Id" CssClass="cart-table">
                            <Columns>
                                <asp:CommandField ShowEditButton="True" />
                                <asp:CommandField ShowDeleteButton="True" />
                                <asp:BoundField DataField="Product_Name" HeaderText="Product Name" />
                                <asp:ImageField DataImageUrlField="Product_Image" HeaderText="Product Image">
                                    <ControlStyle Height="100px" Width="100px" />
                                </asp:ImageField>
                                <asp:BoundField DataField="Product_Price" HeaderText="Product Price" DataFormatString="{0:C}" />
                                <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                                <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
                            </Columns>
                        </asp:GridView>
                    </td>
                </tr>

                <tr>
                    <td style="padding-top:20px;">
                        <table width="100%">
                            <tr>
                                <td class="label-style">
                                    <asp:Label ID="Label1" runat="server" Text="Grand Total" Visible="True"></asp:Label>
                                </td>
                                <td class="label-style">
                                    <asp:Label ID="Label2" runat="server" Text="Rs." Visible="True"></asp:Label>
                                </td>
                                <td class="label-style">
                                    <asp:Label ID="Label3" runat="server" Text="Label" Visible="True"></asp:Label>
                                </td>
                                <td style="text-align:right;">
                                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Confirm Booking" CssClass="btn" />
                                </td>
                                <td class="label-style">
                                    <asp:Label ID="Label4" runat="server" Text="Label" Visible="False"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>