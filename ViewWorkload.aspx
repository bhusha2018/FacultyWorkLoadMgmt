<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewWorkload.aspx.cs" Inherits="Faculty_workload_mgmt.ViewWorkload" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>View Workload</title>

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

    background: url('Img/reg.jpeg') no-repeat center center;
    background-size: cover;

    filter: blur(7px);
    transform: scale(1.1);

    animation: zoomBg 18s infinite alternate ease-in-out;

    z-index: -2;
}

@keyframes zoomBg {
    0% { transform: scale(1.1); }
    100% { transform: scale(1.2); }
}

/* 🔥 OVERLAY */
body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.4);
    z-index: -1;
}

/* 🔥 CONTAINER */
.container {
    padding: 30px;
    animation: fadeIn 1s ease;
}

/* TITLE */
h2 {
    text-align: center;
    color: white;
    margin-bottom: 20px;
}

/* 🔥 CARD */
.card {
    width: 260px;
    background: linear-gradient(45deg, #1cc88a, #13855c);
    color: white;
    padding: 20px;
    border-radius: 12px;
    margin: 20px auto;
    text-align: center;

    animation: fadeUp 0.8s ease forwards;
}

/* 🔥 CARD HOVER */
.card:hover {
    transform: scale(1.05);
    box-shadow: 0 15px 30px rgba(0,0,0,0.4);
    transition: 0.3s;
}

/* 🔥 TABLE BOX */
.table-box {
    background: rgba(255,255,255,0.95);
    padding: 15px;
    border-radius: 12px;

    animation: fadeUp 1s ease;
}

/* TABLE */
.grid th {
    background: #0072ff;
    color: white;
    padding: 10px;
}

.grid td {
    padding: 10px;
    text-align: center;
}

/* 🔥 BUTTON */
.btn {
    margin-bottom: 15px;
    background: linear-gradient(to right, #343a40, #000);
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 8px;
    cursor: pointer;

    transition: 0.3s;
}

/* BUTTON HOVER */
.btn:hover {
    transform: scale(1.07);
    box-shadow: 0 10px 20px rgba(0,0,0,0.4);
}

/* 🔥 ANIMATIONS */
@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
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

</style>
</head>

<body>
<form runat="server">

<div class="container">

    <asp:Button ID="btnBack" runat="server" Text="⬅ Back to Dashboard"
        CssClass="btn" OnClick="btnBack_Click" />

    <h2>My Workload</h2>

    <!-- 🔥 TOTAL HOURS -->
    <div class="card">
        <h3><asp:Label ID="lblHours" runat="server"></asp:Label></h3>
        <p>Total Hours</p>
    </div>

    <!-- 🔥 TABLE -->
    <div class="table-box">
        <asp:GridView ID="gvWorkload" runat="server"
            CssClass="grid"
            AutoGenerateColumns="true"></asp:GridView>
    </div>

</div>

</form>
</body>
</html>