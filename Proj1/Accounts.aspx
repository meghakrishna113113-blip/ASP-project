<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Accounts.aspx.cs" Inherits="Proj1.Accounts" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tick & Trend | Payment</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet" />
    <style type="text/css">
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #d7e9f7, #eaf4fb);
            margin: 0;
            padding: 0;
            color: #2b3e50;
        }

        table {
            border-collapse: collapse;
        }

        .auto-style1 {
            width: 100%;
        }

        /* Elegant panel styling */
        asp\\:Panel, .asp-panel {
            display: block;
        }

        #Panel1, #Panel2 {
            background-color: #ffffffcc;
            border: 1px solid #b3d4fc;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            padding: 40px;
            margin: 30px auto;
            width: 480px;
            text-align: left;
        }

        /* Headings */
        #Label1, #Label8 {
            display: block;
            text-align: center;
            font-size: 22px;
            font-weight: 600;
            color: #1a3c63;
            margin-bottom: 25px;
            letter-spacing: 0.5px;
        }

        /* Labels */
        label, asp\\:Label {
            font-weight: 500;
            color: #1a3c63;
            font-size: 14px;
        }

        /* Textboxes */
        input[type="text"], select {
            width: 95%;
            padding: 10px;
            border: 1px solid #bcd7ef;
            border-radius: 8px;
            outline: none;
            background-color: #f8fbff;
            transition: 0.3s ease;
            font-family: 'Poppins', sans-serif;
        }

        input[type="text"]:focus, select:focus {
            border-color: #67b0e8;
            background-color: #ffffff;
            box-shadow: 0 0 6px rgba(103, 176, 232, 0.4);
        }

        /* Buttons */
        input[type="submit"], button, .asp-button, #Button1, #Button2 {
            background-color: #67b0e8;
            border: none;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            color: white;
            letter-spacing: 0.5px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            transition: 0.3s ease;
            width: 100%;
        }

        input[type="submit"]:hover, #Button1:hover, #Button2:hover {
            background-color: #4d9fe0;
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(103, 176, 232, 0.4);
        }

        /* Validation messages */
        span[id*="Validator"] {
            color: #e63946;
            font-size: 12px;
            font-weight: 500;
        }

        /* Label results */
        #Label5, #Label10 {
            display: block;
            text-align: center;
            font-size: 14px;
            color: #244a73;
            margin-top: 15px;
            font-weight: 500;
        }

        /* Table cell spacing */
        td {
            padding: 8px;
            vertical-align: middle;
        }

        /* Subtle animation */
        #Panel1, #Panel2 {
            animation: fadeIn 0.6s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- Original table structure retained exactly -->
            <table class="auto-style1">
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <!-- Account Details Panel -->
                        <asp:Panel ID="Panel1" runat="server">
                            <table class="auto-style1">
                                <tr>
                                    <td class="auto-style4">
                                        <asp:Label ID="Label1" runat="server" Text="Enter Your Account Details"></asp:Label>
                                    </td>
                                    <td class="auto-style6"></td>
                                    <td class="auto-style2"></td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">
                                        <asp:Label ID="Label2" runat="server" Text="Account Number"></asp:Label>
                                    </td>
                                    <td class="auto-style5">
                                        <asp:TextBox ID="TextBox1" runat="server" OnTextChanged="TextBox1_TextChanged" AutoPostBack="True"></asp:TextBox>
                                    </td>
                                    <td>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Please Enter Account Number"></asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">
                                        <asp:Label ID="Label3" runat="server" Text="Account Type"></asp:Label>
                                    </td>
                                    <td class="auto-style5">
                                        <asp:DropDownList ID="DropDownList1" runat="server" Height="78px" Width="162px">
                                            <asp:ListItem>Current Account</asp:ListItem>
                                            <asp:ListItem>Fixed Deposits</asp:ListItem>
                                            <asp:ListItem>Savings Account</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList1" ErrorMessage="Please select the account type"></asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">
                                        <asp:Label ID="Label4" runat="server" Text="Balance Amount"></asp:Label>
                                    </td>
                                    <td class="auto-style5">
                                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">&nbsp;</td>
                                    <td class="auto-style5">
                                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="SUBMIT" />
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">&nbsp;</td>
                                    <td class="auto-style5">
                                        <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                            </table>
                        </asp:Panel>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <!-- Payment Details Panel -->
                        <asp:Panel ID="Panel2" runat="server" Visible="False">
                            <table class="auto-style1">
                                <tr>
                                    <td class="auto-style10"></td>
                                    <td class="auto-style11">
                                        <asp:Label ID="Label8" runat="server" Text="Payment Details"></asp:Label>
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style10">
                                        <asp:Label ID="Label9" runat="server" Text="Payment Amount"></asp:Label>
                                    </td>
                                    <td class="auto-style11">
                                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                                    </td>
                                    <td>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Please enter the amount"></asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="auto-style10">
                                        <asp:Label ID="Label7" runat="server" Text="Payment Mode"></asp:Label>
                                    </td>
                                    <td class="auto-style11">
                                        <asp:DropDownList ID="DropDownList2" runat="server">
                                            <asp:ListItem>UPI Payment</asp:ListItem>
                                            <asp:ListItem>Cash on delivery</asp:ListItem>
                                            <asp:ListItem>Credit Card</asp:ListItem>
                                            <asp:ListItem>Debit Card</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style10">&nbsp;</td>
                                    <td class="auto-style11">
                                        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Make Payment" />
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style10">&nbsp;</td>
                                    <td class="auto-style11">
                                        <asp:Label ID="Label10" runat="server" Text="Label"></asp:Label>
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                            </table>
                        </asp:Panel>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
