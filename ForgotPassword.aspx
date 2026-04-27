<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Faculty_workload_mgmt.ForgotPassword" %>


<!DOCTYPE html>
<html>
<head runat="server">
<title>Reset Password</title>

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI';
}

/* 🔥 BODY */
body {
    height: 100vh;
    overflow: hidden;
}

/* 🔥 BACKGROUND IMAGE */
body::before {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;

    background: url('Img/Forgot.jpeg') no-repeat center center;
    background-size: cover;

    filter: blur(8px);
    transform: scale(1.1);
    z-index: -2;
}

/* 🔥 DARK OVERLAY */
body::after {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;

    background: rgba(0,0,0,0.35);
    z-index: -1;
}

/* 🔥 GLASS BOX */
.box {
    width: 400px;
    padding: 40px 30px;

    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);

    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(18px);

    border-radius: 20px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.4);
    text-align: center;
}

/* TITLE */
.box h2 {
    color: white;
    margin-bottom: 25px;
}

/* INPUT */
.input-field {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 25px;
    border: none;
    outline: none;
    background: rgba(255,255,255,0.9);
}

/* GROUP */
.input-group {
    position: relative;
}

/* EYE ICON */
.eye-icon {
    position: absolute;
    right: 15px;
    top: 40%;
    transform: translateY(-50%);
    cursor: pointer;
    color: #555;
}

/* BUTTON */
.btn {
    width: 100%;
    padding: 12px;
    border-radius: 25px;
    border: none;

    background: linear-gradient(to right, #0072ff, #00c6ff);
    color: white;

    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    transform: scale(1.05);
}

/* LINK */
a {
    color: #ffd700;
    text-decoration: none;
    font-weight: bold;
}
</style></head>

<body>
<form id="form1" runat="server">

<div class="box">

<h2>Reset Password</h2>

<!-- Username -->
<asp:TextBox ID="txtUser" runat="server" CssClass="input-field" Placeholder="Username"></asp:TextBox>

<!-- New Password -->
<div class="input-group">
    <asp:TextBox ID="txtNew" runat="server" TextMode="Password" CssClass="input-field" Placeholder="New Password"></asp:TextBox>
    <i class="fa-solid fa-eye eye-icon" onclick="togglePass('txtNew', this)"></i>
</div>

<!-- Confirm Password -->
<div class="input-group">
    <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="input-field" Placeholder="Confirm Password"></asp:TextBox>
    <i class="fa-solid fa-eye eye-icon" onclick="togglePass('txtConfirm', this)"></i>
</div>

<!-- Button -->
<asp:Button ID="btnReset" runat="server" Text="Reset Password" CssClass="btn" OnClick="btnReset_Click"/>

<br /><br />
<a href="Login.aspx">Back to Login</a>

</div>

</form>

<!-- 🔥 Script -->
<script>
function togglePass(id, icon) {
    var txt = document.getElementById(id);

    if (txt.type === "password") {
        txt.type = "text";
        icon.classList.remove("fa-eye");
        icon.classList.add("fa-eye-slash");
    } else {
        txt.type = "password";
        icon.classList.remove("fa-eye-slash");
        icon.classList.add("fa-eye");
    }
}
</script>

</body>
</html>