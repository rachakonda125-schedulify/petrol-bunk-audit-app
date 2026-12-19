# Local authentication and permissions

Owner and Manager credentials are stored as PBKDF2-HMAC-SHA256 derived values.
The configured work factor is **600,000 iterations**, with a **16-byte
cryptographically secure random salt** per credential and a **32-byte derived
key**. The hash and salt are encoded as hexadecimal text. The same work factor
is used for Owner passwords and Manager PINs. Test code may inject a smaller
work factor; production construction uses the 600,000 iteration default.
Manager PIN creation, reset, and sign-in require exactly eight ASCII digits.

After five failed attempts for a known active account, sign-in is locked for
15 minutes. The login service serializes attempts per mobile number in-process,
and each failure uses a conditional database update inside a transaction. The
database update reads and increments the current count atomically, so attempts
from separate authentication repository instances cannot overwrite one
another's counts. Successful authentication clears the counter. Manager
deactivation sets the account inactive without deleting the account or its
audit history.
Manager creation, PIN reset and deactivation require an active Owner session;
the account service enforces this rule in addition to the screen controls.

Owner registration continues to use the existing development OTP stub. The
fixed test OTP is not SMS verification and does not prove phone ownership.
The registration password is held in memory temporarily between the password
and outlet registration screens, expires after ten minutes, and is never put in
route arguments or persisted as plaintext. The Owner account and outlet are
created in the same database transaction, then a session is opened after the
credential is verified against the stored hash.

Sessions are held in memory and must be re-established after app restart.
Protected routes check account validity when opened, when the app resumes, and
periodically while open. Protected operations also recheck the account at the
operation boundary. Manager deactivation uses the existing account active
status; it does not add a persisted session table.

This is local application authentication, not server-backed authentication. It
does not provide cross-device account synchronization. The local database is
not tamper-proof: someone with direct access to the device database can alter
account status or audit rows and can attempt offline guesses against credential
hashes. PBKDF2 slows such guesses but does not protect short or commonly chosen
PINs from an attacker who obtains the database. Older outlet records contain
only an owner name, so schema migration leaves them intact but cannot safely
associate them with a new mobile-based Owner account without verified identity
data.
