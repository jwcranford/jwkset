# This file is a simple jq filter that organizes the JWT output in the exact 
# order as specified in IRS publication 5718 (as of May 2025). 
# See https://www.irs.gov/pub/irs-pdf/p5718.pdf, section 1.6.
#
# USAGE
# 	jwkset cert.pem |jq -f jwks.irs5718.jq
# The resulting output can be used to request an API Client ID, as specified
# in that publication.
.keys[] | {"kty": .kty, "kid": .kid, "use": .use, "n": .n, "e": .e, "x5c": .x5c, "x5t": .x5t}
