from app.hello import greet

def test_default():
    assert greet("") == "Hello, World."

def test_trim():
    assert greet("  Jiwon  ") == "Hello, Jiwon."

def test_excited():
    assert greet("Team", excited=True) == "Hello, Team!"
