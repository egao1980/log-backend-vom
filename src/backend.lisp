(in-package #:log-backend-vom)

(defclass vom-backend (log-protocol:stream-log-backend) ())

(defun make-vom-backend (&key stream file pattern)
  "A VOM-BACKEND on STREAM, or appending to FILE. With neither it writes to the
current *ERROR-OUTPUT* (the STREAM-LOG-BACKEND default)."
  (when (and stream file)
    (error "Only one of STREAM or FILE may be supplied"))
  (cond (file
         (make-instance 'vom-backend
                        :stream (open file :direction :output
                                           :if-exists :append
                                           :if-does-not-exist :create)
                        :owns-stream t
                        :pattern pattern))
        (stream (make-instance 'vom-backend :stream stream :pattern pattern))
        (t (make-instance 'vom-backend :pattern pattern))))

(defun use-vom-backend (&key stream file pattern)
  "Bind LOG-PROTOCOL:*LOG-BACKEND* to a vom backend instance.
STREAM, FILE and PATTERN as in MAKE-VOM-BACKEND."
  (setf log-protocol:*log-backend*
        (make-vom-backend :stream stream :file file :pattern pattern)))
