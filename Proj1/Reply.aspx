<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reply.aspx.cs" Inherits="Proj1.Reply" %>



<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Send Email</title>

    <!-- Google Font for aesthetics -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet" />

    <style type="text/css">
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #dbeafe, #eff6ff);
            margin: 0;
            padding: 0;
        }

        form {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        table {
            background-color: #ffffff;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            padding: 40px 60px;
            text-align: left;
            color: #1e3a8a;
        }

        td {
            padding: 8px 10px;
        }

        .auto-style1 {
            width: 100%;
        }

        h1 {
            text-align: center;
            color: #1e3a8a;
            margin-bottom: 10px;
            font-weight: 600;
            font-size: 28px;
        }

        h3 {
            text-align: center;
            color: #2563eb;
            font-weight: 500;
            margin-bottom: 25px;
        }

        asp\:Label {
            font-weight: 500;
        }

        input[type="text"],
        textarea,
        .aspNetDisabled {
            width: 100%;
            padding: 10px;
            border: 1px solid #bfdbfe;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s ease;
            background-color: #f8fafc;
        }

        input[type="text"]:focus,
        textarea:focus {
            outline: none;
            border-color: #3b82f6;
            box-shadow: 0 0 8px rgba(59, 130, 246, 0.3);
            background-color: #ffffff;
        }

        textarea {
            height: 100px;
            resize: none;
        }

        .send-btn {
            background-color: #3b82f6;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
            box-shadow: 0 4px 8px rgba(59, 130, 246, 0.2);
        }

        .send-btn:hover {
            background-color: #2563eb;
            box-shadow: 0 6px 12px rgba(37, 99, 235, 0.3);
            transform: translateY(-1px);
        }

        .footer-note {
            text-align: center;
            font-size: 12px;
            color: #6b7280;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td colspan="4">
                        <h1>📧 Reply to Feedback</h1>
                        <h3>Send a personalized response via email</h3>
                    </td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:Label ID="Label2" runat="server" Text="To"></asp:Label></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:TextBox ID="TextBox1" runat="server" placeholder="Recipient email"></asp:TextBox></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:Label ID="Label3" runat="server" Text="From"></asp:Label></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:TextBox ID="TextBox2" runat="server" placeholder="Your email address"></asp:TextBox></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:Label ID="Label4" runat="server" Text="Subject"></asp:Label></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:TextBox ID="TextBox3" runat="server" placeholder="Enter email subject"></asp:TextBox></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:Label ID="Label5" runat="server" Text="Body"></asp:Label></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td><asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" placeholder="Write your message here..."></asp:TextBox></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td colspan="4" style="text-align:center; padding-top:20px;">
                        <asp:Button ID="Button1" runat="server" CssClass="send-btn" OnClick="Button1_Click" Text="Send Email" />
                    </td>
                </tr>

                <tr>
                    <td colspan="4">
                        <p class="footer-note">Your message will be sent securely via email.</p>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>