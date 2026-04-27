<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Default.aspx.cs"
    Inherits="Faculty_workload_mgmt._Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
/* 🔥 BACKGROUND */
body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;

    background: url('Img/Dashboard.jpg') no-repeat center center;
    background-size: cover;

    filter: blur(6px);
    transform: scale(1.1);

    z-index: -2;
}

/* 🔥 HERO */
.hero {
    text-align: center;
    padding-top: 120px;
    color: white;

    animation: fadeDown 1s ease;
}

.hero h1 {
    font-size: 45px;
    margin-bottom: 15px;
}

.hero p {
    font-size: 18px;
    opacity: 0.9;
}

/* 🔥 BUTTON */
.btn-main {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 25px;

    border-radius: 25px;
    background: linear-gradient(to right, #0072ff, #00c6ff);
    color: white;
    text-decoration: none;
    font-weight: bold;

    transition: 0.3s;
}

.btn-main:hover {
    transform: scale(1.1);
}

/* 🔥 ANIMATION */
@keyframes fadeDown {
    from { opacity: 0; transform: translateY(-40px); }
    to { opacity: 1; transform: translateY(0); }
}

</style>

<!-- 🔥 HERO ONLY -->
<div class="hero">
    <h1>Faculty Workload Management System</h1>
    <p>Manage faculty, subjects and workload efficiently</p>

    <!-- 🔥 BUTTON -->
    <a href="Login.aspx" class="btn-main">Get Started</a>
</div>

</asp:Content>