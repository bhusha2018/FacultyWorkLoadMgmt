<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Faculty_workload_mgmt.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - Faculty Workload System</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI'; }

body { height:100vh; overflow:hidden; }

body::before {
    content:"";
    position:absolute;
    width:100%; height:100%;
    background:url('Img/Reg.jpeg') no-repeat center center;
    background-size:cover;
    filter:blur(8px);
    transform:scale(1.1);
    z-index:-2;
}

body::after {
    content:"";
    position:absolute;
    width:100%; height:100%;
    background:rgba(0,0,0,0.35);
    z-index:-1;
}

.register-box {
    width:380px;
    padding:35px 30px;
    position:absolute;
    top:50%; left:50%;
    transform:translate(-50%,-50%);
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(18px);
    border-radius:20px;
    box-shadow:0 10px 40px rgba(0,0,0,0.4);
    text-align:center;
}

.user-icon { font-size:60px; color:white; margin-bottom:10px; }
.title { font-size:28px; margin-bottom:25px; color:white; }

.input-group { position:relative; margin-bottom:15px; }

.input-group i {
    position:absolute;
    top:50%; left:15px;
    transform:translateY(-50%);
    color:#555;
}

.input-field {
    width:100%;
    padding:12px 12px 12px 40px;
    border-radius:25px;
    border:none;
    outline:none;
    background:rgba(255,255,255,0.9);
}

.btn-register {
    width:100%;
    padding:12px;
    border-radius:25px;
    border:none;
    background:linear-gradient(to right,#ff7e5f,#feb47b);
    color:white;
    font-weight:bold;
    cursor:pointer;
}

.link {
    margin-top:15px;
    color:white;
}

.link a {
    color:yellow;
    text-decoration:none;
}

.error {
    color:yellow;
    font-size:13px;
    margin-bottom:5px;
}
</style>
</head>

<body>

<form id="form1" runat="server" autocomplete="off">

<div class="register-box">

<div class="user-icon">
<i class="fa-solid fa-user-plus"></i>
</div>

<div class="title">Create Account</div>

<!-- USERNAME -->
<div class="input-group">
<i class="fa-solid fa-user"></i>
<asp:TextBox ID="txtUser" runat="server" ClientIDMode="Static"
    CssClass="input-field"
    Placeholder="Username or Email"></asp:TextBox>
</div>

<asp:RequiredFieldValidator ID="rfvUser" runat="server"
    ControlToValidate="txtUser"
    ErrorMessage="❌ Username required"
    CssClass="error" Display="Dynamic" />

<!-- PASSWORD -->
<div class="input-group">
<i class="fa-solid fa-lock"></i>
<asp:TextBox ID="txtPass" runat="server" ClientIDMode="Static"
    TextMode="Password"
    CssClass="input-field"
    Placeholder="Password"></asp:TextBox>
</div>

<asp:RequiredFieldValidator ID="rfvPass" runat="server"
    ControlToValidate="txtPass"
    ErrorMessage="❌ Password required"
    CssClass="error" Display="Dynamic" />

<!-- BUTTON -->
<asp:Button ID="btnRegister" runat="server"
    Text="REGISTER"
    CssClass="btn-register"
    OnClick="btnRegister_Click" />

<!-- LINK -->
<div class="link">
    Already have an account?
    <a href="Login.aspx">Login</a>
</div>

</div>

</form>

</body>
</html>