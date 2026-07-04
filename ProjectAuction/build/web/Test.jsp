<html>
<head>
    <script type="text/javascript">
        function validate()
        {
            var email = document.myForm.email.value;
            var reg = /^([A-Za-z0-9_\-\.])+\@([A-Za-z0-9_\-\.])+\.([A-Za-z]{2,4})$/;
            if(email === "")
            {
               disp.innerHTML = ("Please Enter Mobile Number");
               return false;
            }
            else if (reg.test(email) === false) 
            {
                disp.innerHTML = ('Invalid Email Address');
                return (false);
            }
        }
    </script>
</head>
<body>
    <p align="center" id="disp" style="color: red !important;"></p>
    <form name="myForm" action="Register.jsp" method="post" onsubmit="return validate();">
    <input type="text" name="email">
    <input type="submit" value="Register">
    </form>
</body>
</html>