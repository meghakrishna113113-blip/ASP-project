<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="Proj1.viewproduct" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Products</title>
    <!-- Google Font for elegant heading -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Roboto&display=swap" rel="stylesheet" />

    <style type="text/css">
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #dbeafe; /* Pale pastel blue */
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            margin: 20px 0;
            color: #1e3a8a; /* Deep navy blue for contrast */
            letter-spacing: 1px;
        }

        .auto-style1 {
            width: 100%;
            margin: 0 auto;
        }

        .product-box {
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            background: #f8fafc;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
            padding: 10px;
            text-align: center;
            transition: transform 0.2s ease-in-out;
        }

        .product-box:hover {
            transform: translateY(-5px);
            box-shadow: 0px 6px 12px rgba(0,0,0,0.15);
        }

        .product-box img {
            border-radius: 8px;
        }

        .auto-style2 {
            height: 26px;
            font-size: 16px;
            font-weight: bold;
            color: #0f172a;
        }

        .auto-style3 {
            height: 189px;
        }

        .price-label {
            font-size: 16px;
            font-weight: bold;
            color: #059669; /* Soft green for price */
        }

        .desc-label {
            font-size: 14px;
            color: #475569;
            padding: 0 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>✨ Explore Our Elegant Watch Collection ✨</h2>
        </div>
        <table class="auto-style1">
            <tr>
                <td>
                    <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" CellPadding="15">
                        <ItemTemplate>
                            <div class="product-box">
                                <asp:ImageButton 
                                    ID="ImageButton1" 
                                    runat="server" 
                                    CommandArgument='<%# Eval("Product_id") %>' 
                                    Height="185px" 
                                    Width="170px"
                                    ImageUrl='<%# Eval("Product_Image") %>' 
                                    OnCommand="ImageButton1_Command" />
                                <br />
                                <asp:Label ID="Label1" runat="server" CssClass="auto-style2" Text='<%# Eval("Product_Name") %>'></asp:Label>
                                <br />
                                <asp:Label ID="Label2" runat="server" CssClass="price-label" Text='<%# "₹ " + Eval("Product_Price") %>'></asp:Label>
                                <br />
                                <asp:Label ID="Label3" runat="server" CssClass="desc-label" Text='<%# Eval("Product_Description") %>'></asp:Label>
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
