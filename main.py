import sys
from PySide6.QtWidgets import QApplication
from weather_app.window import WeatherWindow

def main():
    app = QApplication(sys.argv)
    app.setApplicationName("香港天气助手")
    app.setOrganizationName("Personal")
    window = WeatherWindow()
    window.show()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
