FC = gfortran
FFLAGS = -O2 -fPIC
LDFLAGS = -shared

SRC_DIR = f_src
BUILD_DIR = build/fortran
SRC_FILES = $(SRC_DIR)/constants.f90 $(SRC_DIR)/utils.f90 $(SRC_DIR)/coords.f90 $(SRC_DIR)/gauss_legendre.f90 $(SRC_DIR)/solve_real_poly.f90 $(SRC_DIR)/ellipse.f90 $(SRC_DIR)/stellar.f90 $(SRC_DIR)/spots.f90 $(SRC_DIR)/ellc.f90
TARGET = $(BUILD_DIR)/libellc.so
INSTALL_DIR = ./ellc

$(TARGET): $(SRC_FILES) | $(BUILD_DIR)
	$(FC) $(FFLAGS) $(LDFLAGS) -J$(BUILD_DIR) $(SRC_FILES) -o $(TARGET)  

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)
	
install:
	cp $(TARGET) $(INSTALL_DIR)/

clean:
	rm -rf $(BUILD_DIR)