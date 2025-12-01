<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Editproduct.aspx.cs" Inherits="Proj1.Editproduct" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td>
                        <asp:GridView ID="GridView1" runat="server" OnRowUpdating="GridView1_RowUpdating" AutoGenerateColumns="False" DataKeyNames="Product_id" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing">
                            <Columns>
                                <asp:BoundField DataField="Product_id" HeaderText="Product_Id" />
                                <asp:ImageField DataImageUrlField="Product_Image" HeaderText="ProductImage">
                                    <ControlStyle Height="150px" Width="150px" />
                                </asp:ImageField>
                                <asp:BoundField DataField="Category_Id" HeaderText="Category_Id" />
                                <asp:BoundField DataField="Product_Name" HeaderText="Product_Name" />
                                <asp:BoundField DataField="Product_Description" HeaderText="Product_Description" />
                                <asp:BoundField DataField="Product_Price" HeaderText="Product_Price" />
                                <asp:BoundField DataField="Product_stock" HeaderText="Product_Stock" />
                                <asp:BoundField DataField="Product_Status" HeaderText="Product_Status" />
                                <asp:TemplateField HeaderText="Update_Image">
                                    <ItemTemplate>
                                        <table class="auto-style1">
                                            <tr>
                                                <td>
                                                    <asp:FileUpload ID="FileUpload2" runat="server" />
                                                </td>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:HiddenField ID="HiddenField2" runat="server" Value='<%# Bind("Product_Image") %>' />
                                                </td>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Image ID="Image2" runat="server" Height="120px" ImageUrl='<%# Bind("Product_Image") %>' Width="161px" />
                                                </td>
                                                <td>&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>&nbsp;</td>
                                                <td>&nbsp;</td>
                                            </tr>
                                        </table>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:CommandField HeaderText="Edit" ShowEditButton="True" />
                            </Columns>
                            <EmptyDataTemplate>
                                <table class="auto-style1">
                                    <tr>
                                        <td>
                                            <asp:FileUpload ID="FileUpload1" runat="server" />
                                        </td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Bind("Product_Image") %>' />
                                        </td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Image ID="Image1" runat="server" Height="72px" ImageUrl='<%# Bind("Product_Image") %>' Width="89px" />
                                        </td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                    </tr>
                                </table>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
