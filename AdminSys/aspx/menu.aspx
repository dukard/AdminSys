<%@ Page Language="C#" AutoEventWireup="true" CodeFile="menu.aspx.cs" Inherits="aspx_menu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="../css/estilomenu5.css" />
    <link rel='stylesheet' href='../css/menu.css' />
    <script  src='../js/prefixfree.min.js'></script>
    <title>ADMINSYS</title>
</head>
    
<body>

<form id="form1" runat="server">
<asp:HiddenField ID="iduser" runat="server" />
<asp:HiddenField ID="marca" runat="server" />
<asp:HiddenField ID="agencia" runat="server" />


<div class="nav__bar">
    
    <br />
    <center><a href="#" onclick="window.location.reload();"><img id="iconov" width="60" height="60" src="../img/icono_cap3.png" /></a></center>
    <br /><br />

    <a href="#" class="nav__trigger">
        <div class="bars"></div>
    </a>


    <br /><br />


    <nav class="sidebar-navigation">
    
    
        <nav class="navbar">
    <ul class="navbar__menu">
        <li class="navbar__item">
            <a id="icon1" href="#" class="navbar__link"><img width="40" height="40" src="../img/logistica.png" /><span>Logistica</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon2" href="#" class="navbar__link"><img width="40" height="40" src="../img/yo.png" /><span>Reporte2</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon3" href="#" class="navbar__link"><img width="40" height="40" src="../img/pie.png" /><span>Reporte3</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon4" href="#" class="navbar__link"><img width="40" height="40" src="../img/stat2.png" /><span>Reporte4</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon5" href="#" class="navbar__link"><img width="40" height="40" src="../img/resumen.png" /><span>Reporte5</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon6" href="#" class="navbar__link"><i data-feather="help-circle"></i><span>Reporte6</span></a>
        </li>
        <li class="navbar__item">
            <a id="icon7" href="#" class="navbar__link"><i data-feather="settings"></i><span>Reporte7</span></a>
        </li>
    </ul>
</nav>


    
    </nav>




</div>

<main class="main">
    <section class="content">
<article class="article">
    <center>
        <iframe id="ventana2" src="" scrolling="no" frameborder="0"></iframe>
    </center>
</article>
    </section>   
</main>

<nav class="nav">
        <div class="screen">
        <nav class="main-nav" role="navigation">
            <ul>
                <li class="liga"><a id="m1" href="#"><img width="60" height="60" src="../img/catego.png" />&nbsp;&nbsp;&nbsp;<span>Categorias</span></a></li>
                <li class="liga"><a id="m2" href="#"><img width="60" height="60" src="../img/inventario.png" />&nbsp;&nbsp;&nbsp;<span>Inventario</span></a></li>
                <li class="liga"><a id="m3" href="#"><img width="60" height="60" src="../img/ubi2.png" />&nbsp;&nbsp;&nbsp;<span>Ubicaciones</span></a></li>
                <li class="liga"><a id="m4" href="#"><img width="60" height="60" src="../img/usersnuevos.png" />&nbsp;&nbsp;&nbsp;<span>Personal de Soporte</span></a></li>
                <li class="liga"><a id="m5" href="#"><img width="60" height="60" src="../img/recep_mat.png" />&nbsp;&nbsp;&nbsp;<span>Recepción Material</span></a></li>
                <li class="liga"><a id="m6" href="#"><img width="60" height="60" src="../img/equipos.png" />&nbsp;&nbsp;&nbsp;<span>Importar Equipos</span></a></li>
            </ul>
        </nav>
    </div>
</nav>


    


    








        
   <script src='../js/feather.min.js'></script>
    <script src='../js/classList.min.js'></script>
    <script src='../js/smoothscroll.js'></script>
    <script id="rendered-js">

        feather.replace();

        let navigation = {
            // Variables
            $navTrigger: document.querySelector('.nav__trigger'),
            $nav: document.querySelector('.nav'),
            /////$navItems: document.querySelectorAll('.nav__item a'),
            $navItems2: document.querySelectorAll('.liga a'),
            $main: document.querySelector('.main'),
            transitionEnd: 'webkitTransitionEnd otransitionend oTransitionEnd msTransitionEnd transitionend',
            isOpeningNav: false,

            init() {
                let self = this;

                // Reset overflow and height on load
                self.$main.style.overflow = 'auto';
                self.$main.style.height = 'auto';


                // Handle scroll events
                window.addEventListener('scroll', e => {
                    if (window.scrollY == 0 && self.isOpeningNav) {
                        self.isOpeningNav = false;

                        // Add a small delay
                        setTimeout(function () {
                            self.openNavigation();
                        }, 150);
                    }
                });

                // Handle .nav__trigger click event
                self.$navTrigger.addEventListener('click', e => {
                    e.preventDefault();

                    if (!self.$navTrigger.classList.contains('is-active')) {
                        if (window.scrollY !== 0) {
                            // Scroll to top
                            window.scroll({ top: 0, left: 0, behavior: 'smooth' });

                            // Enable opening nav
                            self.isOpeningNav = true;
                        } else {
                            self.openNavigation();
                        }
                    } else {
                        self.closeNavigation();
                    }
                });

                /*
                // Handle .nav__item click events
                self.$navItems.forEach(navLink => {
                    navLink.addEventListener('click', function (e) {
                        e.preventDefault();

                        // Remove is-active from all .nav__items
                        self.$navItems.forEach(el => {
                            el.classList.remove('is-active');
                        });

                        // Ad is-active to clicked .nav__item
                        this.classList.add('is-active');

                        // Transition the page
                        self.transitionPage();
                    });
                });
                */

                // Handle .nav__item2 click events
                self.$navItems2.forEach(navLink => {
                    navLink.addEventListener('click', function (e) {
                        e.preventDefault();

                        // Remove is-active from all .liga
                        self.$navItems2.forEach(el => {
                            el.classList.remove('is-active');
                        });

                        // Ad is-active to clicked .liga
                        this.classList.add('is-active');

                        // Transition the page
                        self.transitionPage();
                    });
                });
            },



            openNavigation() {
                let self = this;

                // .nav--trigger active
                self.$navTrigger.classList.add('is-active');

                // body froze
                document.body.classList.add('is-froze');

                // Remove old inline styles
                if (self.$main.style.removeProperty) {
                    self.$main.style.removeProperty('overflow');
                    self.$main.style.removeProperty('height');
                } else {
                    self.$main.style.removeAttribute('overflow');
                    self.$main.style.removeAttribute('height');
                }

                // .main active
                self.$main.classList.add('is-active');
            },

            closeNavigation() {
                let self = this;

                // .nav--trigger inactive
                self.$navTrigger.classList.remove('is-active');

                // .main inactive
                self.$main.classList.remove('is-active');
                self.$main.addEventListener('transitionend', e => {
                    if (e.propertyName == 'transform' && !self.$navTrigger.classList.contains('is-active')) {
                        // Reset overflow and height
                        self.$main.style.overflow = 'auto';
                        self.$main.style.height = 'auto';

                        // body unfroze
                        document.body.classList.remove('is-froze');
                    }
                });

                // no-csstransitions fallback
                if (document.documentElement.classList.contains('no-csstransitions')) {
                    // .main inactive
                    self.$main.classList.remove('is-active');

                    // body unfroze
                    document.body.classList.remove('is-froze');
                }
            },

            transitionPage() {
                let self = this;

                // .main transitioning
                self.$main.classList.add('is-transition-out');
                self.$main.addEventListener('transitionend', e => {
                    if (e.propertyName == 'clip-path') {
                        if (self.$main.classList.contains('is-transition-in')) {
                            self.$main.classList.remove('is-transition-in');
                            self.$main.classList.remove('is-transition-out');
                            self.closeNavigation();
                        }

                        if (self.$main.classList.contains('is-transition-out')) {
                            self.$main.classList.remove('is-transition-out');

                            // Add new content to .main

                            setTimeout(function () {
                                self.$main.classList.add('is-transition-in');
                            }, 500);
                        }
                    }
                });
            }
        };


        navigation.init();
        //# sourceURL=pen.js
    </script>
    <!-- <script src="../js/jquery.min.js.download.js"></script> -->
    <script src="../js/jquery-1.11.3.min.js"></script>
    <script id="rendered-js2">
        //Custom JS
        $(document).ready(function () {

            var ventana = false;
            var pagina = "";
            /*var ddrs = new Array();
            ddrs[0] = ".aspx";
            ddrs[1] = ".aspx";
            ddrs[2] = ".aspx";
            ddrs[3] = ".aspx";
            ddrs[4] = ".aspx";
            ddrs[5] = ".aspx";
            ddrs[6] = ".aspx";
            ddrs[7] = ".aspx";
            ddrs[8] = ".aspx";
            ddrs[9] = ".aspx";*/


            ////////////////////

            $('ul li').on('click', function () {
                $('li').removeClass('active');
                $(this).addClass('active');
            });


            ////////////////////////



            $("#ventana2").attr("width", (screen.width - 180));
            $("#ventana2").attr("height", (screen.height - 170));



            $('a.nav__trigger').click(function (e) {

                if (ventana) {
                    setTimeout(function () {
                        $('nav.main-nav').toggleClass('toggled');
                    }, 50);
                    $('.sidebar-navigation').fadeIn();                    
                }
                else {
                    setTimeout(function () {
                        $('nav.main-nav').toggleClass('toggled');
                    }, 300);
                    $('.sidebar-navigation').fadeOut();
                }

                ventana = !ventana;

                e.preventDefault();
            }); //target-burger-click


            $('.liga a').click(function (e) {

                switch ($(this).attr("id")) {
                    case "m1": pagina = "categorias.aspx"; break;
                    case "m2": pagina = "altainventario.aspx"; break;
                    case "m3": pagina = "ubicaciones.aspx"; break;
                    case "m4": pagina = "soporte.aspx"; break;
                    case "m5": pagina = "recep_mat.aspx?iduser=" + $("#iduser").val(); break;
                    case "m6": pagina = "importdevices.aspx?iduser=" + $("#iduser").val(); break;
                }

                $("#ventana2").css({ 'border': 'solid 1px rgba(255,255,255,0.5)', 'border-radius': '5px', 'box-shadow':'0 5px 15px 5px rgba(255,255,255,0.5)' });
                $("#ventana2").attr("src", pagina);

                if (ventana) {
                    setTimeout(function () {
                        $('nav.main-nav').toggleClass('toggled');
                    }, 350);

                    setTimeout(function () {
                        $('.sidebar-navigation').fadeIn();
                    }, 500);
                }
                else {
                    setTimeout(function () {
                        $('nav.main-nav').toggleClass('toggled');
                    }, 700);

                    setTimeout(function () {
                        $('.sidebar-navigation').fadeOut();
                    }, 900);                    
                }

                ventana = !ventana;

                e.preventDefault();

            });

            $(".navbar__link").click(function (e) {

                switch ($(this).attr("id")) {
                    case "icon1": pagina = "logistica.aspx"; break;
                    case "icon2": pagina = "qrarticulos.aspx"; break;
                    case "icon3": pagina = ".aspx"; break;
                }

                $("#ventana2").css({ 'border': 'solid 1px rgba(255,255,255,0.5)', 'border-radius': '5px', 'box-shadow': '0 5px 15px 5px rgba(255,255,255,0.5)' });
                $("#ventana2").attr("src", pagina);

                
                e.preventDefault();

            });



        }); //doc-rdy
//# sourceURL=pen.js
    </script>



        
    </form>
</body>
</html>
