// ==UserScript==
// @name         Entree = saut de ligne, Maj+Entree = envoyer (Claude, ChatGPT)
// @namespace    entree-inversee
// @version      1.0
// @description  Inverse Entree et Maj+Entree dans la zone de saisie de claude.ai et chatgpt.com
// @match        https://claude.ai/*
// @match        https://chatgpt.com/*
// @match        https://chat.openai.com/*
// @run-at       document-start
// @grant        none
// ==/UserScript==

(function () {
  'use strict';

  // Zone de saisie : champ texte ou zone editable (ProseMirror).
  function estZoneSaisie(el) {
    return el && (el.tagName === 'TEXTAREA' || el.isContentEditable);
  }

  window.addEventListener('keydown', function (e) {
    if (!e.isTrusted) return;                       // ignore nos propres touches simulees
    if (e.key !== 'Enter' || e.isComposing) return;
    if (e.ctrlKey || e.altKey || e.metaKey) return; // laisse les autres raccourcis intacts
    const cible = e.target;
    if (!estZoneSaisie(cible)) return;

    e.preventDefault();
    e.stopImmediatePropagation();

    // Entree -> Maj+Entree (saut de ligne) ; Maj+Entree -> Entree (envoyer)
    const saut = !e.shiftKey;
    const simule = new KeyboardEvent('keydown', {
      key: 'Enter', code: e.code || 'Enter', keyCode: 13, which: 13,
      shiftKey: saut, bubbles: true, cancelable: true, composed: true
    });
    cible.dispatchEvent(simule);

    // Si le site n'a pas gere lui-meme le saut de ligne, on l'insere.
    if (saut && !simule.defaultPrevented) {
      if (cible.tagName === 'TEXTAREA') {
        cible.setRangeText('\n', cible.selectionStart, cible.selectionEnd, 'end');
        cible.dispatchEvent(new Event('input', { bubbles: true }));
      } else {
        document.execCommand('insertLineBreak');
      }
    }
  }, true);
})();
