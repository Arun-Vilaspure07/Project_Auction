'use strict';

var header = document.getElementById('js-rotate');
var button = document.getElementById('js-menu-button');
var hamburger = document.getElementById('js-hamburger');
button.onclick = function (e) {
  e.preventDefault;
  header.classList.toggle('main-header--rotate');
  hamburger.classList.toggle('menu-button__hb--is-active');
};