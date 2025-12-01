
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="singleprdct.aspx.cs" Inherits="Proj1.singleprdct" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Page</title>
    <style type="text/css">
        body {
            background: linear-gradient(to right, #f5e6ff, #e8f4ff);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #2e86c1;
            padding: 12px 20px;
        }

        .nav-brand {
            font-size: 22px;
            font-weight: bold;
            color: white;
        }

        .nav-links {
            display: flex;
            gap: 20px;
        }

        .nav-links a, 
        .nav-links asp\:LinkButton {
            color: white;
            text-decoration: none;
            font-size: 16px;
        }

        /* Product Card */
        .product-card {
            max-width: 850px;
            margin: 50px auto;
            display: flex;
            gap: 25px;
            background: rgba(255,255,255,0.9);
            border-radius: 20px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
            padding: 30px;
            align-items: flex-start;
        }

        .product-image img {
            border-radius: 12px;
            max-width: 280px;   /* reduced size */
            height: auto;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        .product-details {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .product-details label {
            font-size: 16px;
            font-weight: 600;
            color: #444;
            margin-right: 10px;
        }

        .value-label {
            font-weight: normal;
            color: #333;
        }

        /* Stylish Description */
        .description-label {
            font-size: 15px;
            font-style: italic;
            color: #6a1b9a; /* purple accent */
            line-height: 1.6;
            display: block;
            margin-top: 5px;
        }

        /* Quantity Row */
        .qty-row {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .qty-row asp\:Button {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            border: none;
            font-size: 18px;
            font-weight: bold;
            background: #ff4dd2;
            color: white;
            cursor: pointer;
        }

        .qty-row asp\:TextBox {
            width: 60px;
            text-align: center;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 6px;
            font-size: 16px;
        }

        /* Action Buttons */
        .actions {
            margin-top: 20px;
            display: flex;
            gap: 15px;
        }

        .actions asp\:Button {
            padding: 10px 25px;
            border-radius: 25px;
            border: none;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
        }

        #Button3 {
            background: #c833ff;
            color: white;
        }

        #Button4 {
            background: #2e86c1;
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar -->
        <div class="navbar">
            <div class="nav-brand">🛍 Watch Store</div>
            <div class="nav-links">
                <a href="home.aspx">Home</a>
                <asp:LinkButton ID="lnkViewCart" runat="server" PostBackUrl="viewcart.aspx" ForeColor="White">View Cart</asp:LinkButton>
            </div>
        </div>

        <!-- Product Card -->
        <div class="product-card">
            <!-- Left: Image -->
            <div class="product-image">
                <asp:Image ID="Image1" runat="server" Height="260px" Width="280px" />
            </div>

            <!-- Right: Details -->
            <div class="product-details">
                <div>
                    <asp:Label ID="Label1" runat="server" Text="Name"></asp:Label>
                    <asp:Label ID="Label5" runat="server" Text="Label" CssClass="value-label"></asp:Label>
                </div>
                <div>
                    <asp:Label ID="Label3" runat="server" Text="Description"></asp:Label>
                    <asp:Label ID="Label7" runat="server" Text="Label" CssClass="description-label"></asp:Label>
                </div>
                <div>
                    <asp:Label ID="Label2" runat="server" Text="Price"></asp:Label>
                    <asp:Label ID="Label6" runat="server" Text="Label" CssClass="value-label"></asp:Label>
                </div>
                <div>
                    <asp:Label ID="Label4" runat="server" Text="Stock"></asp:Label>
                    <asp:Label ID="Label8" runat="server" Text="Label" CssClass="value-label"></asp:Label>
                </div>

                <!-- Quantity -->
                <div class="qty-row">
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="-" />
                    <asp:TextBox ID="TextBox1" runat="server" OnTextChanged="TextBox1_TextChanged"></asp:TextBox>
                    <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="+" />
                </div>

                <!-- Hidden Labels -->
                <asp:Label ID="Label9" runat="server" Text="Label" Visible="False"></asp:Label>
                <asp:Label ID="Label10" runat="server" Text="Label" Visible="False"></asp:Label>

                <!-- Actions -->
                <div class="actions">
                    <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="Add to cart" />
                    <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" Text="Continue" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>