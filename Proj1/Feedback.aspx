<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Proj1.Feedback" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Feedback</title>
    <style type="text/css">
        body {
            background-color: #e6f2ff; /* Pale blue */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }

        form {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 600px;
        }

        .auto-style1 {
            width: 100%;
        }

        .auto-style2 {
            width: 445px;
        }

        .auto-style3 {
            width: 256px;
            padding: 8px 0;
        }

        .auto-style3 label {
            font-weight: bold;
            color: #333333;
        }

        input[type="text"] {
    width: 250px;
    height: 35px;
    padding: 6px 10px;
    font-size: 14px;
    border: 1px solid #ccc;
    border-radius: 5px;
    margin-top: 5px;
}


        .submit-button {
            background-color: #4da6ff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .submit-button:hover {
            background-color: #3399ff;
        }

        .auto-style3 .asp-label {
            margin-top: 10px;
            display: block;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">
                        <asp:Label ID="Label1" runat="server" Text="Please post your review"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr><td class="auto-style2"></td><td class="auto-style3"></td><td></td></tr>
                <tr><td class="auto-style2"></td><td class="auto-style3"></td><td></td></tr>
                <tr>
                    <td class="auto-style2"></td>
                    <td class="auto-style3">
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="SUBMIT" CssClass="submit-button" />
                    </td>
                    <td></td>
                </tr>
                <tr><td class="auto-style2"></td><td class="auto-style3"></td><td></td></tr>
                <tr>
                    <td class="auto-style2"></td>
                    <td class="auto-style3">
                        <asp:Label ID="Label2" runat="server" Text="Label" Visible="False"></asp:Label>
                    </td>
                    <td></td>
                </tr>
                <tr><td class="auto-style2"></td><td class="auto-style3"></td><td></td></tr>
                <tr><td class="auto-style2"></td><td class="auto-style3"></td><td></td></tr>
            </table>
        </div>
    </form>
</body>
</html>

