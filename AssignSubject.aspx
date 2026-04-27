<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AssignSubject.aspx.cs" Inherits="Faculty_workload_mgmt.AssignSubject" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Assign Subject</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>
body {
    margin: 0;
    font-family: 'Segoe UI';
    height: 100vh;
    overflow: hidden;
}

/* BACKGROUND */
body::before {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: url('Img/faculty.jpg') no-repeat center center;
    background-size: cover;
    filter: blur(12px);
    transform: scale(1.1);
    z-index: -2;
}

/* OVERLAY */
body::after {
    content: "";
    position: fixed;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.35);
    z-index: -1;
}

/* CENTER */
form {
    width: 100%;
    height: 100%;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* CARD */
.card {
    width: 380px;
    padding: 30px;
    border-radius: 20px;
    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(20px);
    box-shadow: 0 15px 35px rgba(0,0,0,0.3);
    text-align: center;
}

/* TITLE */
h2 {
    color: white;
    margin-bottom: 20px;
}

/* INPUT GROUP */
.input-group {
    position: relative;
    margin-bottom: 16px;
}

/* ICON */
.input-group i {
    position: absolute;
    left: 14px;
    top: 50%;
    transform: translateY(-50%);
    color: #555;
}

/* INPUT */
.input {
    width: 100%;
    padding: 10px 12px 10px 38px;
    border-radius: 25px;
    border: none;
    outline: none;
    background: rgba(255,255,255,0.95);
    box-sizing: border-box;
}

/* BUTTON */
.btn {
    width: 100%;
    padding: 12px;
    border-radius: 25px;
    border: none;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    color: white;
    font-weight: bold;
    cursor: pointer;
}

/* MESSAGE */
.msg {
    margin-top: 15px;
    color: #fff;
    font-weight: bold;
}
</style>
</head>

<body>

<form id="form1" runat="server">

<div class="card">

<h2><i class="fa fa-book"></i> Assign Subject</h2>

<!-- Faculty -->
<div class="input-group">
    <i class="fa fa-user"></i>
    <asp:DropDownList ID="ddlFaculty" runat="server" CssClass="input"></asp:DropDownList>
</div>

<!-- Subject -->
<div class="input-group">
    <i class="fa fa-book-open"></i>
    <asp:TextBox ID="txtSubject" runat="server" CssClass="input" Placeholder="Subject"></asp:TextBox>
</div>

<!-- Hours -->
<div class="input-group">
    <i class="fa fa-clock"></i>
    <asp:DropDownList ID="ddlHours" runat="server" CssClass="input">
        <asp:ListItem Text="-- Select Hours --" Value="" />
        <asp:ListItem>1</asp:ListItem>
        <asp:ListItem>2</asp:ListItem>
        <asp:ListItem>3</asp:ListItem>
        <asp:ListItem>4</asp:ListItem>
        <asp:ListItem>5</asp:ListItem>
        <asp:ListItem>6</asp:ListItem>
        <asp:ListItem>7</asp:ListItem>
        <asp:ListItem>8</asp:ListItem>
        <asp:ListItem>9</asp:ListItem>
        <asp:ListItem>10</asp:ListItem>
    </asp:DropDownList>
</div>

<asp:Button ID="btnAssign" runat="server" Text="Assign Subject" CssClass="btn" OnClick="btnAssign_Click" />

<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

</div>

</form>

</body>
</html>