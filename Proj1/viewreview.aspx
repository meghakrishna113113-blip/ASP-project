<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewreview.aspx.cs" Inherits="Proj1.viewreview" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Feedbacks</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background-color: #e6f0fa; /* pale blue background */
            font-family: 'Segoe UI', sans-serif;
        }

        .grid-container {
            max-width: 700px;
            margin: 50px auto;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 25px;
        }

        h2 {
            color: #1b4f72;
            font-weight: 600;
        }

        .table {
            background-color: #f8fbff;
        }

        .table th {
            background-color: #cce0ff;
            color: #003366;
            text-align: center;
        }

        .table td {
            vertical-align: middle;
        }

        a {
            color: #007bff;
            font-weight: 500;
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 6px;
            background-color: #d6e9ff;
            transition: all 0.3s ease;
        }

        a:hover {
            background-color: #007bff;
            color: #fff;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="grid-container">
            <h2 class="text-center mb-4">User Feedbacks</h2>
            <asp:GridView ID="gridview1" runat="server" CssClass="table table-bordered table-striped text-center"
                AutoGenerateColumns="False" DataKeyNames="Review_id">
                <Columns>
                    <asp:BoundField DataField="Name" HeaderText="Username" />
                    <asp:BoundField DataField="Review_msg" HeaderText="Feedback" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="LinkButton1" runat="server" 
                                CommandArgument='<%# Eval("Review_id") %>' 
                                OnCommand="LinkButton1_Command1">Reply</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>