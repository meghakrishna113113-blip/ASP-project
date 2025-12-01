<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="user_mngmnt.aspx.cs" Inherits="Proj1.user_mngmnt" %>




<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Users</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        .grid-container { max-width:750px; margin:40px auto; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="grid-container">
            <h2 class="text-center mb-4">Users List</h2>
            
            <br />
            <br />
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="User_id" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating">
                 <Columns>
                    <asp:CommandField ShowEditButton="True" />
                    <asp:BoundField DataField="Name" HeaderText="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="User_status" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Manage">
                        <ItemTemplate>
                            <asp:RadioButtonList ID="RadioButtonList1" runat="server" SelectedValue='<%# Eval("User_status") %>'>
                                <asp:ListItem>Available</asp:ListItem>
                                <asp:ListItem>Unavailable</asp:ListItem>
                            </asp:RadioButtonList>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            
            <br />
            
        
    </form>
</body>
</html>