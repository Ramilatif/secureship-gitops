terraform {
  # State stocké dans GitLab (chiffré au repos, versionné, verrouillé pendant les apply).
  # Adresses dans backend.hcl ; identifiants via TF_HTTP_USERNAME / TF_HTTP_PASSWORD.
  backend "http" {}
}
