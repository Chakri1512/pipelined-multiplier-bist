;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; This file contains functions to fix the current icc sdf generation
;;;
;;; The pins go from bottom to top or left to right based on the lists.
;;;
;;; Functions:
;;;
;;; pin-assign - creates icc set_physical_pin_constraints commands
;;;              suggested put into <DESIGN>.pin_pad_constraints.tcl
;;;
;;; create-antenna-interface  - creates modules that can be placed on the
;;;                             periphery of the design to buffer and
;;;                             drive inputs and outputs.  This allows
;;;                             primary input antenna problems to be
;;;                             mitigated
;;;
;;; create-rp-buffers - this will create relative placed buffers at the
;;;                     periphery of the design in order to keep all
;;;                     signals internal to the chip.  This allows icc
;;;                     to perform diode insertion to protect antenna
;;;                     violations.  These will be placed right next
;;;                     to the endcaps and will be fixed placement.
;;;                     There will be one rp cell per edge.
;;; 


;;; The standard cell match regular expression
(setq HOLD-REGEXP  "(HOLD D (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      HOLD-RISE    "(HOLD (posedge D) (negedge G) %s)\n   "
      HOLD-FALL    "(HOLD (negedge D) (negedge G) %s)"

      HOLD-REGEXP2  "(HOLD D (negedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      HOLD-RISE2    "(HOLD (posedge D) (negedge CK) %s)\n   "
      HOLD-FALL2    "(HOLD (negedge D) (negedge CK) %s)"

      HOLD-REGEXP3  "(HOLD D (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      HOLD-RISE3    "(HOLD (posedge D) (posedge CK) %s)\n   "
      HOLD-FALL3    "(HOLD (negedge D) (posedge CK) %s)"

      SETUP-REGEXP "(SETUP D (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      SETUP-RISE   "(SETUP (posedge D) (negedge G) %s)\n   "
      SETUP-FALL   "(SETUP (negedge D) (negedge G) %s)"

      SETUP-REGEXP2 "(SETUP D (negedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      SETUP-RISE2   "(SETUP (posedge D) (negedge CK) %s)\n   "
      SETUP-FALL2   "(SETUP (negedge D) (negedge CK) %s)"

      SETUP-REGEXP3 "(SETUP D (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      SETUP-RISE3   "(SETUP (posedge D) (posedge CK) %s)\n   "
      SETUP-FALL3   "(SETUP (negedge D) (posedge CK) %s)"

      REMOVAL-REGEXP "(REMOVAL RD (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE   "(REMOVAL (posedge RD) (negedge G) %s)\n   "
      REMOVAL-FALL   "(REMOVAL (negedge RD) (negedge G) %s)"
      
      REMOVAL-REGEXP2 "(REMOVAL RD (negedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE2   "(REMOVAL (posedge RD) (negedge CK) %s)\n   "
      REMOVAL-FALL2   "(REMOVAL (negedge RD) (negedge CK) %s)"
      
      REMOVAL-REGEXP3 "(REMOVAL RD (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE3   "(REMOVAL (posedge RD) (posedge CK) %s)\n   "
      REMOVAL-FALL3   "(REMOVAL (negedge RD) (posedge CK) %s)"
      
      REMOVAL-REGEXP4 "(REMOVAL S (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE4   "(REMOVAL (posedge S) (posedge CK) %s)\n   "
      REMOVAL-FALL4   "(REMOVAL (negedge S) (posedge CK) %s)"
      
      REMOVAL-REGEXP5 "(REMOVAL SD (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE5   "(REMOVAL (posedge SD) (posedge CK) %s)\n   "
      REMOVAL-FALL5   "(REMOVAL (negedge SD) (posedge CK) %s)"
      
      REMOVAL-REGEXP6 "(REMOVAL SD (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      REMOVAL-RISE6   "(REMOVAL (posedge SD) (negedge G) %s)\n   "
      REMOVAL-FALL6   "(REMOVAL (negedge SD) (negedge G) %s)"
      
      RECOVERY-REGEXP "(RECOVERY RD (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE   "(RECOVERY (posedge RD) (negedge G) %s)\n   "
      RECOVERY-FALL   "(RECOVERY (negedge RD) (negedge G) %s)"

      RECOVERY-REGEXP2 "(RECOVERY RD (negedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE2   "(RECOVERY (posedge RD) (negedge CK) %s)\n   "
      RECOVERY-FALL2   "(RECOVERY (negedge RD) (negedge CK) %s)"

      RECOVERY-REGEXP3 "(RECOVERY RD (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE3   "(RECOVERY (posedge RD) (posedge CK) %s)\n   "
      RECOVERY-FALL3   "(RECOVERY (negedge RD) (posedge CK) %s)"

      RECOVERY-REGEXP4 "(RECOVERY S (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE4   "(RECOVERY (posedge S) (posedge CK) %s)\n   "
      RECOVERY-FALL4   "(RECOVERY (negedge S) (posedge CK) %s)"

      RECOVERY-REGEXP5 "(RECOVERY SD (posedge CK) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE5   "(RECOVERY (posedge SD) (posedge CK) %s)\n   "
      RECOVERY-FALL5   "(RECOVERY (negedge SD) (posedge CK) %s)"

      RECOVERY-REGEXP6 "(RECOVERY SD (negedge G) \\(([-0-9:.]*)\\)\\(([-0-9:.]*)\\))"
      RECOVERY-RISE6   "(RECOVERY (posedge SD) (negedge G) %s)\n   "
      RECOVERY-FALL6   "(RECOVERY (negedge SD) (negedge G) %s)"
      )
      


(defun fix-corner-sdf ()
  ;; returns a report of all the gates used in the design.
  (interactive)
  (let ((hold 0)
	(setup 0)
	(removal 0)
	(recovery 0)
	(typical 0)
	(period 0)
	(auto-save-default nil)	; don't auto save (to save memory)
	rise-time fall-time)

    ;; We need to save memory!!
    ;; turn off the undo buffer for this operation
    (buffer-disable-undo (current-buffer))

    (goto-char (point-min))
    (while (re-search-forward HOLD-REGEXP nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    hold (+ 1 hold))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format HOLD-RISE rise-time))
      (insert (format HOLD-FALL fall-time)))
    
    (goto-char (point-min))
    (while (re-search-forward HOLD-REGEXP2 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    hold (+ 1 hold))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format HOLD-RISE2 rise-time))
      (insert (format HOLD-FALL2 fall-time)))
    
    (goto-char (point-min))
    (while (re-search-forward HOLD-REGEXP3 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    hold (+ 1 hold))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format HOLD-RISE3 rise-time))
      (insert (format HOLD-FALL3 fall-time)))
    
    (goto-char (point-min))
    (while (re-search-forward SETUP-REGEXP nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    setup (+ 1 setup))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format SETUP-RISE rise-time))
      (insert (format SETUP-FALL fall-time)))

    (goto-char (point-min))
    (while (re-search-forward SETUP-REGEXP2 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    setup (+ 1 setup))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format SETUP-RISE2 rise-time))
      (insert (format SETUP-FALL2 fall-time)))

    (goto-char (point-min))
    (while (re-search-forward SETUP-REGEXP3 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    setup (+ 1 setup))
      (goto-char (match-beginning 0))
      (kill-line)
      (insert (format SETUP-RISE3 rise-time))
      (insert (format SETUP-FALL3 fall-time)))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL fall-time))))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP2 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE2 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL2 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP3 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE3 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL3 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP4 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE4 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL4 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP5 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE5 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL5 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward REMOVAL-REGEXP6 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    removal (+ 1 removal))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format REMOVAL-RISE6 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format REMOVAL-FALL6 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP2 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE2 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL2 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP3 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE3 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL3 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP4 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE4 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL4 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP5 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE5 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL5 fall-time))))

    (goto-char (point-min))
    (while (re-search-forward RECOVERY-REGEXP6 nil t)
      (setq rise-time (buffer-substring-no-properties (match-beginning 1) (match-end 1))
	    fall-time (buffer-substring-no-properties (match-beginning 2) (match-end 2))
	    recovery (+ 1 recovery))
      (goto-char (match-beginning 0))
      (kill-line)
      (if (not (equal "(::)" rise-time))
	  (insert (format RECOVERY-RISE6 rise-time)))
      (if (not (equal "(::)" fall-time))
	  (insert (format RECOVERY-FALL6 fall-time))))

    ;; now fix all sdf entries without a typical delay value
    (goto-char (point-min))
    (while (re-search-forward "\\([-0-9.]+\\)::\\([-0-9.]+\\)" nil t)
      (setq rise-time (string-to-number (buffer-substring-no-properties (match-beginning 1) (match-end 1)))
	    fall-time (string-to-number (buffer-substring-no-properties (match-beginning 2) (match-end 2)))
	    typical   (+ 1 typical))
      (goto-char (match-end 1))
      (forward-char 1)
      (insert (format "%0.4f" (/ (+ rise-time fall-time) 2.0))))

    ;; now comment out any period definitions - use library default here. NB: FIX LATER
    (goto-char (point-min))
    (while (re-search-forward "(period" nil t)
      (backward-char 7)
      (insert "//")
      (forward-char 7)
      (setq period (+ 1 period)))

    (message "Fixed %d hold %d setup %d removal %d recovery %d typical constraints %d period" hold setup removal recovery typical period)))
    
