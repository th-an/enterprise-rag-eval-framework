"""Output sanitization — LLM02/05: treat LLM output as untrusted."""
import html

def sanitize_output(text: str) -> str:
    return html.escape(text)

def parameterized_query(template: str, params: dict) -> tuple:
    # Never interpolate LLM output into SQL/HTML — use parameterization
    return template, params
