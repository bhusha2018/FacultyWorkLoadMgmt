<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FacultyDashboard.aspx.cs" Inherits="Faculty_workload_mgmt.FacultyDashboard" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>Faculty Dashboard</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>

/* 🔥 BODY */
body {
    margin: 0;
    font-family: 'Segoe UI';
    overflow: hidden;
}

/* 🔥 BACKGROUND IMAGE */
body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;

    background: url('Img/Reg.jpeg') no-repeat center center;
    background-size: cover;

    filter: blur(6px);
    transform: scale(1.1);

    animation: zoomBg 18s infinite alternate ease-in-out;

    z-index: -2;
}

@keyframes zoomBg {
    0% { transform: scale(1.1); }
    100% { transform: scale(1.2); }
}

/* 🔥 DARK OVERLAY */
body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    z-index: -1;
}

/* 🔥 SIDEBAR */
.sidebar {
    width: 240px;
    height: 100vh;
    background: rgba(0,0,0,0.6);
    position: fixed;
    color: white;
    backdrop-filter: blur(10px);

    animation: slideSidebar 0.7s ease;
}

.sidebar h2 {
    text-align: center;
    padding: 20px;
    border-bottom: 1px solid #555;
    animation: fadeDown 0.7s ease;
}

.sidebar a {
    display: block;
    padding: 12px 20px;
    color: #ddd;
    text-decoration: none;

    opacity: 0;
    transform: translateX(-20px);
    animation: menuFade 0.5s ease forwards;
    transition: 0.3s;
}

.sidebar a:nth-child(2) { animation-delay: 0.2s; }
.sidebar a:nth-child(3) { animation-delay: 0.4s; }
.sidebar a:nth-child(4) { animation-delay: 0.6s; }

.sidebar a:hover {
    background: rgba(255,255,255,0.2);
    padding-left: 30px;
    color: #fff;
}

/* 🔥 TOPBAR */
.topbar {
    margin-left: 240px;
    height: 60px;
    background: rgba(255,255,255,0.85);
    backdrop-filter: blur(10px);
    display: flex;
    justify-content: space-between;
    padding: 0 20px;
    align-items: center;

    animation: fadeIn 1s ease;
}

/* 🔥 MAIN */
.main {
    margin-left: 240px;
    padding: 20px;
}

/* 🔥 CARDS */
.cards {
    display: flex;
    gap: 20px;
}

.card {
    flex: 1;
    padding: 20px;
    border-radius: 12px;
    color: white;

    backdrop-filter: blur(10px);

    animation: fadeUp 0.8s ease forwards;
    opacity: 0;
}

.card:nth-child(1) { animation-delay: 0.2s; }
.card:nth-child(2) { animation-delay: 0.4s; }

.card1 { background: linear-gradient(45deg, #4e73df, #224abe); }
.card2 { background: linear-gradient(45deg, #1cc88a, #13855c); }

/* 🔥 CARD HOVER */
.card:hover {
    transform: translateY(-10px) scale(1.05);
    box-shadow: 0 20px 40px rgba(0,0,0,0.4);
}

/* 🔥 ANIMATIONS */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes fadeUp {
    from {
        transform: translateY(40px);
        opacity: 0;
    }
    to {
        transform: translateY(0);
        opacity: 1;
    }
}

@keyframes slideSidebar {
    from {
        transform: translateX(-100%);
        opacity: 0;
    }
    to {
        transform: translateX(0);
        opacity: 1;
    }
}

@keyframes menuFade {
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes fadeDown {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

</style>
</head>

<body>
<form runat="server">

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>Faculty Panel</h2>

    <a href="FacultyDashboard.aspx"><i class="fa fa-home"></i> Dashboard</a>
    <a href="ViewWorkload.aspx"><i class="fa fa-table"></i> View Workload</a>
    <a href="Logout.aspx"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

<!-- TOPBAR -->
<div class="topbar">
    <h3>Dashboard</h3>
    <span>
        Welcome <%= Session["user"] %> 👋
    </span>
</div>

<!-- MAIN -->
<div class="main">

    <div class="cards">

        <div class="card card1">
            <h3><asp:Label ID="lblSubjects" runat="server"></asp:Label></h3>
            <p>My Subjects</p>
        </div>

        <div class="card card2">
            <h3><asp:Label ID="lblHours" runat="server"></asp:Label></h3>
            <p>Total Hours</p>
        </div>

    </div>

  

</div>

</form>
</body>
</html>