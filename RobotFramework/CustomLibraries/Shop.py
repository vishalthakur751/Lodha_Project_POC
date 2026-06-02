from robot.api.deco import keyword, library


@library
class Shop:
    #def __init__(self):

    @keyword
    #method name will be converted into keyword name
    def hello_world(self):
        print("Hello World")



