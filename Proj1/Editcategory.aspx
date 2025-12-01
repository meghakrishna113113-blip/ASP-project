<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Editcategory.aspx.cs" Inherits="Proj1.Editcategory" %>





<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            margin-left: 249px;
        }
        .auto-style3 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                      <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="auto-style2"
    Width="594px" DataKeyNames="Category_Id"
    OnRowCancelingEdit="GridView1_RowCancelingEdit" 
    OnRowEditing="GridView1_RowEditing" 
    OnRowUpdating="GridView1_RowUpdating">
    <Columns>
        <asp:CommandField ShowEditButton="True" />
        <asp:BoundField DataField="Category_name" HeaderText="category name" />
        <asp:ImageField DataImageUrlField="Category_image" HeaderText="category image">
            <ControlStyle Height="150px" Width="150px" />
        </asp:ImageField>
        <asp:BoundField DataField="Category_status" HeaderText="category status" />
        <asp:BoundField DataField="Category_description" HeaderText="category description" />
        <asp:TemplateField HeaderText="Update image">
            <ItemTemplate>
                <!-- Optionally show current image or simply leave empty -->
                <table class="auto-style1">
                    <tr>
                        <td>
                            <asp:FileUpload ID="FileUpload2" runat="server" />
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            <asp:HiddenField ID="HiddenField2" runat="server" Value='<%# Bind("Category_Image") %>' />
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Image ID="Image1" runat="server" Height="45px" ImageUrl='<%# Bind("Category_Image") %>' Width="52px" />
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style3"></td>
                        <td class="auto-style3"></td>
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                    </tr>
                </table>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Bind("Category_image") %>' />
                <asp:Image ID="ImagePreview" runat="server" ImageUrl='<%# Bind("Category_image") %>' Width="60px" />
            </EditItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>

                    </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <br />
                    <asp:Label ID="Label1" runat="server" Height="43px" Text="Label" Width="297px"></asp:Label>
                    <br />
                    <br />
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>