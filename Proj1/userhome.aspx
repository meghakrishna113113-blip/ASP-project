<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userhome.aspx.cs" Inherits="Proj1.userhome" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tick & Trend – Explore Watches</title>

    <!-- Stylish Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            padding: 0;
            background: #e6f0f5;          /* ✅ pale blue background */
            font-family: 'Poppins', sans-serif;
            color: #333;
        }

        /* Catchy page heading */
        .page-title {
            text-align: center;
            padding: 60px 20px 30px;
            font-family: 'Playfair Display', serif;
            font-size: 2.8rem;
            font-weight: 700;
            color: #0f3057;              /* deep blue for contrast */
            letter-spacing: 1px;
        }

        .page-subtitle {
            text-align: center;
            margin-top: -10px;
            margin-bottom: 40px;
            font-size: 1.1rem;
            color: #555;
        }

        /* Grid layout for categories */
        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 35px;
            padding: 0 40px 80px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Premium card style */
        .watch-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            text-align: center;
            padding: 24px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .watch-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.15);
        }

        /* Constrained images */
        .watch-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 16px;
            display: block;
        }

        .watch-name {
            margin-top: 18px;
            font-size: 1.3rem;
            font-weight: 600;
            font-family: 'Playfair Display', serif;
            color: #0f3057;
        }

        .watch-desc {
            margin-top: 10px;
            font-size: 0.95rem;
            color: #666;
            line-height: 1.4;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- ✨ Catchy heading to inspire purchase -->
        <h1 class="page-title">Find Your Perfect Timepiece</h1>
        <p class="page-subtitle">Luxury & precision that elevate your style</p>

        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="4" RepeatLayout="Flow"
            CssClass="category-grid">
            <ItemTemplate>
                <div class="watch-card">
                    <asp:ImageButton ID="ImageButton1" runat="server"
                        CommandArgument='<%# Eval("Category_Id") %>'
                        ImageUrl='<%# Eval("Category_Image") %>'
                        OnCommand="ImageButton1_Command"
                        CssClass="watch-img" />
                    <div class="watch-name">
                        <asp:Label ID="Label1" runat="server"
                            Text='<%# Eval("Category_Name") %>'></asp:Label>
                    </div>
                    <div class="watch-desc">
                        <asp:Label ID="Label2" runat="server"
                            Text='<%# Eval("Category_Description") %>'></asp:Label>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </form>
</body>
</html>--%>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userhome.aspx.cs" Inherits="Proj1.userhome" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tick & Trend – Explore Watches</title>

    <!-- Stylish Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            padding: 0;
            background: #e6f0f5;          /* ✅ pale blue background */
            font-family: 'Poppins', sans-serif;
            color: #333;
        }

        /* ✅ Navbar */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
            background: #111;
        }

        header h1 {
            color: #fff;
            font-size: 26px;
            letter-spacing: 1px;
            font-family: 'Playfair Display', serif;
        }

        header h1 span {
            color: #e63946;
        }

        nav a {
            color: #fff;
            margin-left: 35px;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }

        nav a:hover {
            color: #e63946;
        }

        /* Catchy page heading */
        .page-title {
            text-align: center;
            padding: 60px 20px 30px;
            font-family: 'Playfair Display', serif;
            font-size: 2.8rem;
            font-weight: 700;
            color: #0f3057;              /* deep blue for contrast */
            letter-spacing: 1px;
        }

        .page-subtitle {
            text-align: center;
            margin-top: -10px;
            margin-bottom: 40px;
            font-size: 1.1rem;
            color: #555;
        }

        /* Grid layout for categories */
        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 35px;
            padding: 0 40px 80px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Premium card style */
        .watch-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            text-align: center;
            padding: 24px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .watch-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.15);
        }

        /* Constrained images */
        .watch-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 16px;
            display: block;
        }

        .watch-name {
            margin-top: 18px;
            font-size: 1.3rem;
            font-weight: 600;
            font-family: 'Playfair Display', serif;
            color: #0f3057;
        }

        .watch-desc {
            margin-top: 10px;
            font-size: 0.95rem;
            color: #666;
            line-height: 1.4;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- ✅ Navbar Added -->
        <header>
            <h1>TICK <span>&</span> TREND</h1>
            <nav>
                <a href="Feedback.aspx">Feedback</a>
            </nav>
        </header>

        <!-- ✨ Catchy heading to inspire purchase -->
        <h1 class="page-title">Find Your Perfect Timepiece</h1>
        <p class="page-subtitle">Luxury & precision that elevate your style</p>

        <asp:DataList ID="DataList1" runat="server"
            RepeatColumns="4" RepeatLayout="Flow"
            CssClass="category-grid">
            <ItemTemplate>
                <div class="watch-card">
                    <asp:ImageButton ID="ImageButton1" runat="server"
                        CommandArgument='<%# Eval("Category_Id") %>'
                        ImageUrl='<%# Eval("Category_Image") %>'
                        OnCommand="ImageButton1_Command"
                        CssClass="watch-img" />
                    <div class="watch-name">
                        <asp:Label ID="Label1" runat="server"
                            Text='<%# Eval("Category_Name") %>'></asp:Label>
                    </div>
                    <div class="watch-desc">
                        <asp:Label ID="Label2" runat="server"
                            Text='<%# Eval("Category_Description") %>'></asp:Label>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </form>
</body>
</html>