document.documentElement.classList.add('js');

(function () {
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  // Hero field: short dashes that ease away from a fine pointer.
  // Started after idle so it is not on the LCP path. Skipped entirely
  // when the user prefers reduced motion.
  scheduleHeroField(reduce);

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

function scheduleHeroField(reduce) {
  if (reduce) return;
  var hero = document.querySelector('.hero');
  if (!hero) return;
  var start = function () {
    if (!hero.isConnected || hero.querySelector('.hero-field')) return;
    mountHeroField(hero);
  };
  if (window.requestIdleCallback) window.requestIdleCallback(start, { timeout: 1500 });
  else window.setTimeout(start, 300);
}

function mountHeroField(hero) {
  var canvas = document.createElement('canvas');
  canvas.className = 'hero-field';
  canvas.setAttribute('aria-hidden', 'true');
  hero.insertBefore(canvas, hero.firstChild);
  var ctx = canvas.getContext('2d', { alpha: true });
  if (!ctx) return;

  var fine = window.matchMedia('(hover: hover) and (pointer: fine)').matches;
  var ambient = !fine;
  var cream = 'rgba(237,230,217,0.2)';
  var ash = 'rgba(168,161,149,0.28)';
  var particles = [];
  var dpr = 1;
  var cssW = 0;
  var cssH = 0;
  var pointer = { x: 0, y: 0, inside: false };
  var raf = 0;
  var onScreen = false;
  var radius = 132;
  var radius2 = radius * radius;
  var repel = 11;

  function layout() {
    cssW = hero.clientWidth;
    cssH = hero.clientHeight;
    if (cssW < 2 || cssH < 2) return;
    dpr = Math.min(2, window.devicePixelRatio || 1);
    canvas.width = Math.round(cssW * dpr);
    canvas.height = Math.round(cssH * dpr);

    var portrait = null;
    var fig = hero.querySelector('.portrait');
    if (fig) {
      var heroBox = hero.getBoundingClientRect();
      var figBox = fig.getBoundingClientRect();
      portrait = {
        l: figBox.left - heroBox.left - 12,
        t: figBox.top - heroBox.top - 12,
        r: figBox.right - heroBox.left + 8,
        b: figBox.bottom - heroBox.top + 6,
      };
    }

    var gap = cssW < 520 ? 34 : cssW < 1000 ? 32 : 36;
    var cols = Math.max(1, Math.round(cssW / gap));
    var rows = Math.max(1, Math.round(cssH / gap));
    var cap = cssW < 520 ? 160 : cssW < 1000 ? 260 : 360;
    if (cols * rows > cap) {
      gap *= Math.sqrt((cols * rows) / cap);
      cols = Math.max(1, Math.round(cssW / gap));
      rows = Math.max(1, Math.round(cssH / gap));
    }
    var originX = (cssW - (cols - 1) * gap) / 2;
    var originY = (cssH - (rows - 1) * gap) / 2;
    particles = [];
    var row, col, x, y, phase, mark;
    for (row = 0; row < rows; row++) {
      for (col = 0; col < cols; col++) {
        x = originX + col * gap;
        y = originY + row * gap;
        if (portrait && x > portrait.l && x < portrait.r && y > portrait.t && y < portrait.b) continue;
        phase = (col * 0.65 + row * 1.15) % 6.283185307179586;
        mark = {
          hx: x,
          hy: y,
          x: x,
          y: y,
          ha: ((col * 3 + row * 5) % 7) * 0.05 - 0.15,
          a: 0,
          phase: phase,
          ash: (col + row) % 7 === 0,
          len: 5 + ((col * 2 + row) % 4),
        };
        mark.a = mark.ha;
        particles.push(mark);
      }
    }
  }

  function stop() {
    if (!raf) return;
    cancelAnimationFrame(raf);
    raf = 0;
  }

  function kick() {
    if (raf || !onScreen || document.hidden) return;
    raf = requestAnimationFrame(frame);
  }

  function frame(now) {
    raf = 0;
    if (!onScreen || document.hidden) return;
    var active = fine && pointer.inside;
    var px = 0;
    var py = 0;
    if (active) {
      var rect = hero.getBoundingClientRect();
      px = pointer.x - rect.left;
      py = pointer.y - rect.top;
    }
    var settling = false;
    var i, p, tx, ty, ta, dx, dy, dist2, dist, influence, delta;
    for (i = 0; i < particles.length; i++) {
      p = particles[i];
      tx = p.hx;
      ty = p.hy;
      ta = p.ha;
      if (active) {
        dx = p.hx - px;
        dy = p.hy - py;
        dist2 = dx * dx + dy * dy;
        if (dist2 < radius2 && dist2 > 0.01) {
          dist = Math.sqrt(dist2);
          influence = 1 - dist / radius;
          influence = influence * influence;
          tx += (dx / dist) * repel * influence;
          ty += (dy / dist) * repel * influence;
          ta = Math.atan2(dy, dx);
        }
      } else if (ambient) {
        ta = p.ha + Math.sin(now * 0.0004 + p.phase) * 0.35;
        tx += Math.sin(now * 0.00025 + p.phase) * 1.05;
        ty += Math.cos(now * 0.00022 + p.phase) * 1.05;
      }
      p.x += (tx - p.x) * 0.08;
      p.y += (ty - p.y) * 0.08;
      delta = ta - p.a;
      if (delta > Math.PI) delta -= Math.PI * 2;
      else if (delta < -Math.PI) delta += Math.PI * 2;
      p.a += delta * 0.08;
      if (!ambient && (Math.abs(p.x - p.hx) > 0.15 || Math.abs(p.a - p.ha) > 0.012)) settling = true;
    }

    ctx.clearRect(0, 0, canvas.width, canvas.height);
    ctx.lineCap = 'round';
    ctx.lineWidth = dpr;
    strokePass(false, cream);
    strokePass(true, ash);

    if (ambient || active || settling) raf = requestAnimationFrame(frame);
  }

  function strokePass(wantAsh, color) {
    ctx.beginPath();
    ctx.strokeStyle = color;
    var i, p, half, ca, sa, x, y;
    for (i = 0; i < particles.length; i++) {
      p = particles[i];
      if (p.ash !== wantAsh) continue;
      half = p.len * 0.5 * dpr;
      ca = Math.cos(p.a) * half;
      sa = Math.sin(p.a) * half;
      x = p.x * dpr;
      y = p.y * dpr;
      ctx.moveTo(x - ca, y - sa);
      ctx.lineTo(x + ca, y + sa);
    }
    ctx.stroke();
  }

  if (fine) {
    hero.addEventListener(
      'pointermove',
      function (event) {
        pointer.x = event.clientX;
        pointer.y = event.clientY;
        pointer.inside = true;
        kick();
      },
      { passive: true },
    );
    hero.addEventListener('pointerleave', function () {
      pointer.inside = false;
      kick();
    });
  }

  document.addEventListener('visibilitychange', function () {
    if (document.hidden) stop();
    else kick();
  });

  layout();
  if (window.ResizeObserver) {
    new ResizeObserver(function () {
      layout();
      if (onScreen) kick();
    }).observe(hero);
  }
  if (window.IntersectionObserver) {
    new IntersectionObserver(function (entries) {
      onScreen = entries[0].isIntersecting;
      if (onScreen) kick();
      else stop();
    }).observe(hero);
  } else {
    onScreen = true;
    kick();
  }
}
