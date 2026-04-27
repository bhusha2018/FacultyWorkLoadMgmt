<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="Faculty_workload_mgmt.Logout" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Logout</title>

    <!-- SweetAlert -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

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

    background: url('Img/logout.png') no-repeat center center;
    background-size: cover;

    filter: blur(8px);
    transform: scale(1.1);

    animation: zoomBg 15s infinite alternate ease-in-out;

    z-index: -2;
}

@keyframes zoomBg {
    0% { transform: scale(1.1); }
    100% { transform: scale(1.25); }
}

/* 🔥 DARK OVERLAY */
body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.5);
    z-index: -1;
}

/* 🔥 CENTER CONTENT */
.center-box {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* 🔥 LOADING TEXT */
.logout-text {
    color: white;
    font-size: 26px;
    font-weight: bold;
    text-align: center;

    animation: fadeUp 1s ease;
}

/* 🔥 DOT ANIMATION */
.dots::after {
    content: '';
    animation: dotsAnim 1.5s infinite;
}

@keyframes dotsAnim {
    0% { content: ''; }
    33% { content: '.'; }
    66% { content: '..'; }
    100% { content: '...'; }
}

/* 🔥 FADE UP */
@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="center-box">
    <div class="logout-text">
        Logging you out<span class="dots"></span>
    </div>
</div>

</form>

</body>
</html>