<%@ Page Title="" Language="C#" MasterPageFile="~/default.Master" AutoEventWireup="true" CodeBehind="student.aspx.cs" Inherits="WebApplication21.student" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <center>
    <table border="2">
        <tr>
            <td> Student Name :</td>
            <td><asp:TextBox ID="stdname" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Student Gender :</td>
            <td><asp:RadioButton ID="rbmale" runat="server" GroupName="gender" Text="male" />
                <asp:RadioButton ID="rbfemale" runat="server" GroupName="gender" Text="female" />
                <asp:RadioButton ID="rbtr" runat="server" GroupName="gender" Text="transgender" />
            </td>
        </tr>
        <tr>
            <td> Student City :</td>
            <td><asp:DropDownList ID="ddcity" runat="server">
                <asp:ListItem Text="--select city" Value="0"></asp:ListItem>
                <asp:ListItem Text="Delhi" Value="1"></asp:ListItem>
                <asp:ListItem Text="noida" Value="2"></asp:ListItem>
                <asp:ListItem Text="allahabad" Value="3"></asp:ListItem>
                <asp:ListItem Text="banaras" Value="4"></asp:ListItem>
                </asp:DropDownList></td>
        </tr>
        <tr>
            <td></td>
            <td><asp:Button ID="btn" runat="server"  Text="save" OnClick="btn_Click"/></td>
        </tr>
        <tr>
            <td></td>
            <td><asp:GridView ID="gvw" runat="server"  AutoGenerateColumns="False" OnRowCommand="gvw_RowCommand" CellPadding="4" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <%#Eval("id") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <%#Eval("name") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <%#Eval("gender") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <%#Eval("city") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                          <asp:Button ID="dbtn" runat="server"  Text="Delete" CommandArgument=' <%#Eval("id") %>'/>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#FDF5AC" />
                <SortedAscendingHeaderStyle BackColor="#4D0000" />
                <SortedDescendingCellStyle BackColor="#FCF6C0" />
                <SortedDescendingHeaderStyle BackColor="#820000" />
                </asp:GridView></td>
            
            </tr>
    </table>
        
</asp:Content>
