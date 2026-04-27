<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="Faculty_workload_mgmt.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Admin Dashboard</title>

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>
body {
    margin: 0;
    font-family: 'Segoe UI';
    overflow: hidden;
}

/* BACKGROUND */
body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: url('Img/Reg.jpeg') no-repeat center center;
    background-size: cover;
    filter: blur(6px);
    transform: scale(1.1);
    z-index: -2;
}

body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    z-index: -1;
}

/* SIDEBAR */
.sidebar {
    width: 240px;
    height: 100vh;
    background: rgba(0,0,0,0.6);
    position: fixed;
    color: white;
    backdrop-filter: blur(10px);
}

.sidebar h2 {
    text-align: center;
    padding: 20px 0;
}

.sidebar a {
    display: block;
    padding: 12px 20px;
    color: #ddd;
    text-decoration: none;
    transition: 0.3s;
}

.sidebar a i {
    margin-right: 10px;
}

.sidebar a:hover {
    background: rgba(255,255,255,0.2);
    padding-left: 30px;
}

/* TOPBAR */
.topbar {
    margin-left: 240px;
    height: 60px;
    background: rgba(255,255,255,0.85);
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 20px;
}

/* MAIN */
.main {
    margin-left: 240px;
    padding: 60px;
}

/* CARDS */
.cards {
    display: flex;
    gap: 50px;
    justify-content: center;
    align-items: center;
    height: 70vh;
}

/* CARD */
.card {
    width: 300px;
    height: 200px;
    padding: 25px;
    border-radius: 20px;
    color: white;
    cursor: pointer;
    transition: 0.4s;
    text-align: center;
    box-shadow: 0 20px 40px rgba(0,0,0,0.4);
}

.card:hover {
    transform: translateY(-15px) scale(1.08);
}

/* COLORS */
.card1 { background: linear-gradient(135deg, #2c3e50, #4ca1af); }
.card2 { background: linear-gradient(135deg, #1f4037, #99f2c8); }
.card3 { background: linear-gradient(135deg, #ff512f, #dd2476); }

.card i {
    font-size: 45px;
    margin-bottom: 10px;
}

.card h2 {
    font-size: 32px;
}

.card p {
    font-size: 16px;
}
</style>
</head>

<body>
<form runat="server">

<div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="AdminDashboard.aspx"><i class="fa fa-home"></i> Dashboard</a>
    <a href="AddFaculty.aspx"><i class="fa fa-user-plus"></i> Add Faculty</a>
    <a href="AssignSubject.aspx"><i class="fa fa-book"></i> Assign Subjects</a>
    <a href="ManageWorkload.aspx"><i class="fa fa-cogs"></i> Manage Workload</a>
    <a href="ViewFaculty.aspx"><i class="fa fa-users"></i> View Faculty</a>
    <a href="Logout.aspx"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<div class="topbar">
    <h3>Dashboard</h3>
    <!-- 🔥 SAFE SESSION -->
    <span>Welcome <%: Session["user"] ?? "Admin" %> 👋</span>
</div>

<div class="main">

<div class="cards">

<!-- FACULTY -->
<a href="ViewFaculty.aspx" style="text-decoration:none;">
<div class="card card1">
    <i class="fa fa-users"></i>
    <h2><asp:Label ID="lblFaculty" runat="server" Text="0"></asp:Label></h2>
    <p>Total Faculty</p>
</div>
</a>

<!-- SUBJECT -->
<a href="ManageWorkload.aspx" style="text-decoration:none;">
<div class="card card2">
    <i class="fa fa-book-open"></i>
    <h2><asp:Label ID="lblSubjects" runat="server" Text="0"></asp:Label></h2>
    <p>Subjects</p>
</div>
</a>

<!-- PENDING -->
<a href="ManageWorkload.aspx?type=pending" style="text-decoration:none;">
<div class="card card3">
    <i class="fa fa-tasks"></i>
    <h2><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h2>
    <p>Pending Workload</p>
</div>
</a>

</div>

</div>

</form>
</body>
</html>