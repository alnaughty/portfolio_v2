document.documentElement.classList.add('js');

(function () {
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  var clock = document.getElementById('clock');
  if (clock) {
    var fmt = new Intl.DateTimeFormat('en-GB', {
      hour: '2-digit',
      minute: '2-digit',
      timeZone: 'Asia/Manila',
      hour12: false,
    });
    var tick = function () {
      clock.textContent = fmt.format(new Date());
    };
    tick();
    setInterval(tick, 30000);
  }

  var menuButton = document.querySelector('.menu-btn');
  var menu = document.getElementById('menu');
  if (menuButton && menu) {
    var closeMenu = function (restoreFocus) {
      menuButton.setAttribute('aria-expanded', 'false');
      if (menu.hidden) {
        if (restoreFocus) menuButton.focus();
        return;
      }
      var done = false;
      var finish = function () {
        if (done) return;
        done = true;
        menu.hidden = true;
        menu.classList.remove('is-closing');
        if (restoreFocus) menuButton.focus();
      };
      if (reduce) {
        finish();
        return;
      }
      menu.classList.add('is-closing');
      var timer = setTimeout(finish, 500);
      menu.addEventListener('animationend', function onEnd() {
        clearTimeout(timer);
        menu.removeEventListener('animationend', onEnd);
        finish();
      });
    };

    var openMenu = function () {
      menu.hidden = false;
      menuButton.setAttribute('aria-expanded', 'true');
      var first = menu.querySelector('a');
      if (first) first.focus({ preventScroll: true });
    };

    menuButton.addEventListener('click', function () {
      if (menuButton.getAttribute('aria-expanded') === 'true') closeMenu(false);
      else openMenu();
    });
    menu.addEventListener('click', function (event) {
      if (event.target.closest('a')) closeMenu(false);
    });
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && !menu.hidden) closeMenu(true);
    });
    if (location.search.indexOf('menu=open') !== -1) menuButton.click();
  }

  var copyButton = document.getElementById('copy');
  if (copyButton) {
    copyButton.addEventListener('click', function () {
      var status = document.querySelector('.copy-status');
      var mail = document.querySelector('.mail a');
      var address = mail ? mail.getAttribute('href').replace(/^mailto:/, '') : '';
      var report = function (ok) {
        status.textContent = ok ? 'Copied' : 'Select and copy the address above';
      };
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(address).then(
          function () {
            report(true);
          },
          function () {
            report(false);
          },
        );
      } else {
        report(false);
      }
    });
  }

  var sections = Array.prototype.slice.call(document.querySelectorAll('main > section[id]'));
  var navLinks = Array.prototype.slice.call(document.querySelectorAll('.nav a, .menu-sheet a'));
  if ('IntersectionObserver' in window && sections.length && navLinks.length) {
    var ratios = {};
    var setCurrent = function (id) {
      navLinks.forEach(function (link) {
        if (id && link.getAttribute('href') === '#' + id) link.setAttribute('aria-current', 'true');
        else link.removeAttribute('aria-current');
      });
    };
    var navObserver = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          ratios[entry.target.id] = entry.isIntersecting ? entry.intersectionRatio : 0;
        });
        var best = '';
        var bestRatio = 0;
        sections.forEach(function (section) {
          var ratio = ratios[section.id] || 0;
          if (ratio > bestRatio) {
            bestRatio = ratio;
            best = section.id;
          }
        });
        setCurrent(best);
      },
      { threshold: [0.2, 0.35, 0.55, 0.75] },
    );
    sections.forEach(function (section) {
      navObserver.observe(section);
    });
  }

  var form = document.getElementById('contact-form');
  if (form) {
    var setFieldError = function (input, message) {
      input.setAttribute('aria-invalid', 'true');
      var err = document.createElement('p');
      err.className = 'err';
      err.id = input.id + '-err';
      err.textContent = message;
      input.setAttribute('aria-describedby', err.id);
      input.parentNode.appendChild(err);
    };
    var clearFieldErrors = function () {
      form.querySelectorAll('.field .err').forEach(function (node) {
        node.remove();
      });
      form.querySelectorAll('[aria-invalid]').forEach(function (node) {
        node.removeAttribute('aria-invalid');
        node.removeAttribute('aria-describedby');
      });
    };
    form.addEventListener('input', function (event) {
      var input = event.target;
      if (!input || !input.id) return;
      var err = document.getElementById(input.id + '-err');
      if (!err) return;
      err.remove();
      input.removeAttribute('aria-invalid');
      input.removeAttribute('aria-describedby');
    });
    form.addEventListener('submit', function (event) {
      event.preventDefault();
      clearFieldErrors();
      var name = form.querySelector('#f-name');
      var email = form.querySelector('#f-email');
      var message = form.querySelector('#f-msg');
      var valid = true;
      if (!name.value.trim()) {
        setFieldError(name, 'Enter your name.');
        valid = false;
      }
      if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.value.trim())) {
        setFieldError(email, 'Enter a valid email address.');
        valid = false;
      }
      if (!message.value.trim()) {
        setFieldError(message, 'Enter a message.');
        valid = false;
      }
      if (!valid) {
        var firstInvalid = form.querySelector('[aria-invalid="true"]');
        if (firstInvalid) firstInvalid.focus();
        return;
      }

      var button = form.querySelector('button[type="submit"]');
      var label = button.firstChild;
      var previous = label.textContent;
      var formErr = document.getElementById('form-err');
      button.disabled = true;
      label.textContent = 'Sending… ';
      if (formErr) {
        formErr.hidden = true;
        formErr.textContent = '';
      }
      var replyTo = email.value.trim();

      fetch(form.action, {
        method: 'POST',
        headers: { Accept: 'application/json' },
        body: new FormData(form),
      })
        .then(function (response) {
          if (!response.ok) throw new Error('status');
          return response.json();
        })
        .then(function (data) {
          if (!(data.success === true || data.success === 'true')) throw new Error('success');
          var note = document.createElement('p');
          note.className = 'form-success';
          note.setAttribute('role', 'status');
          note.textContent = "Sent. I'll reply to " + replyTo + '.';
          form.replaceChildren(note);
        })
        .catch(function () {
          button.disabled = false;
          label.textContent = previous;
          if (formErr) {
            formErr.hidden = false;
            formErr.textContent = 'Message could not be sent. Write to the email above.';
          }
        });
    });
  }

  if (reduce) return;
  var reveal = document.querySelectorAll('.sec-head, .proj, .also, .xp-row, .about > *, .contact-main, .form');
  reveal.forEach(function (el, index) {
    el.classList.add('rv');
    el.style.setProperty('--i', String(index % 3));
  });
  if ('IntersectionObserver' in window) {
    var revealObserver = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (!entry.isIntersecting) return;
          entry.target.classList.add('in');
          revealObserver.unobserve(entry.target);
        });
      },
      { rootMargin: '0px 0px -10% 0px', threshold: 0.12 },
    );
    reveal.forEach(function (el) {
      revealObserver.observe(el);
    });
  } else {
    reveal.forEach(function (el) {
      el.classList.add('in');
    });
  }
})();
