;;; lsp-ty.el --- summary -*- lexical-binding: t -*-

;; Author: Andrew Christianson
;; Maintainer: Andrew Christianson
;; Version: 0.0.1
;; Package-Requires: (lsp)
;; Homepage: homepage
;; Keywords: keywords


;; This file is not part of GNU Emacs

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.


;;; Commentary:


;;; Code:

(require 'lsp-mode)

(defgroup lsp-ty nil
  ""
  :group 'lsp-mode)

(defcustom lsp-ty-use-uv t
  "Prefer to start with uv instead of direct"
  :type 'boolean
  :group 'lsp-ty)


(defcustom lsp-ty-extra-command-args '()
  ""
  :type '(repeat string)
  :group 'lsp-ty)


(defun lsp-ty--new-connection-args (&optional path)

  (let ((installed (executable-find "ty"))
		(uv (executable-find "uv"))
		(args (cons "server" lsp-ty-extra-command-args)))
	(cond
	 ((and uv lsp-ty-use-uv) (append (list uv "tool" "run" "ty@latest") args))
	 ((and installed) (append (list installed) args))
	 (t (error "can't start ty")))))

(lsp-register-client
 (make-lsp-client
  :new-connection (lsp-stdio-connection (lsp-ty--new-connection-args))

  :major-modes '(python-mode python-ts-mode)
  :server-id 'ty
  :multi-root nil
  :priority 3))

(provide 'lsp-ty)

;;; lsp-ty.el ends here
