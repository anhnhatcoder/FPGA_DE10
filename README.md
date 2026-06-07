# Dự án: Bộ tạo dạng sóng đa năng trên nền tảng FPGA (Waveform Generator)

Dự án này tập trung vào việc thiết kế, mô phỏng và triển khai một hệ thống phát tín hiệu số đa năng trên kit phát triển **DE10-Standard (FPGA Cyclone V)**. Hệ thống cho phép khởi tạo nhiều cấu trúc sóng khác nhau kết hợp với việc tùy biến linh hoạt các tham số thời gian thực phục vụ cho nhu cầu đo đạc, kiểm thử và xử lý tín hiệu.

## 📋 Các tính năng chính

* **Khởi tạo đa dạng sóng**: Hỗ trợ phát 5 loại tín hiệu phổ biến:
* **Sóng Sine**: Tạo dựa trên bảng tra cứu mẫu (LUT) được tối ưu bằng phần mềm MATLAB.
* **Sóng vuông**: Tùy chỉnh linh hoạt chu kỳ nhiệm vụ (Duty Cycle) ở các mức 50% hoặc 25%.
* **Sóng tam giác**: Biên độ tăng/giảm tuyến tính đối xứng, đồng bộ hóa cùng khối tạo sóng vuông.
* **Sóng răng cưa**: Biên độ tăng tuyến tính và giảm đột ngột về mức nền cơ bản.
* **Sóng điện tim (ECG)**: Mô phỏng tín hiệu tim học (gồm các sóng P, T và phức bộ QRS) thông qua dữ liệu mẫu LUT.



* **Điều chỉnh tần số linh hoạt**: Khả năng chuyển đổi qua lại giữa 4 cấp tần số đầu ra từ xung clock gốc 50MHz: **10kHz, 20kHz, 50kHz, và 100kHz**.
* **Tiêm nhiễu thời gian thực**: Tích hợp khối tạo nhiễu giả ngẫu nhiên dựa trên thuật toán thanh ghi dịch phản hồi tuyến tính (LFSR), cho phép cộng nhiễu vào tín hiệu gốc để mô phỏng môi trường thực tế.
* **Giao tiếp phần cứng (Audio Codec)**: Tín hiệu số được cấu hình và truyền qua chip Audio Codec (giao tiếp I2C), chuyển đổi sang tín hiệu tương tự (Analog) xuất ra jack 3.5mm phục vụ đo đạc trực tiếp trên dao động ký (Oscilloscope).

## 🛠️ Kiến trúc hệ thống (RTL)
<img width="972" height="520" alt="image" src="https://github.com/user-attachments/assets/6f01c411-1191-4ad2-a6f9-ca631d4991bb" />


Dự án được phân chia thiết kế theo kiến trúc cấu trúc module rõ ràng:

1. **Bộ chia tần (Frequency Divider)**: Chia xung clock hệ thống 50MHz thành các mức tần số thấp hơn dựa trên công thức cấu hình mẫu định sẵn.
2. **Các khối tạo sóng độc lập**: Hoạt động song song và nhận xung xử lý riêng để liên tục xuất chuỗi mẫu nhị phân 16-bit.
3. **Bộ tạo nhiễu (Noise Gen)**: Tạo ra phân phối dữ liệu ngẫu nhiên thông qua phép toán dịch bit và phản hồi XOR Tap.
4. **Bộ trộn / Bộ chọn (Mixer / Multiplexer)**: Điều hướng dạng sóng cần xuất dựa trên switch gạt cấu hình của người dùng và thực hiện phép toán cộng nhiễu ($Sóng_{ra} = Sóng_{gốc} + Nhiễu$).
5. **Khối điều khiển ngoại vi**: Bao gồm cấu hình cấu trúc I2C cho chip Codec, bộ chuyển đổi song song sang nối tiếp (PISO) cấp dữ liệu cho DAC, và hiển thị trạng thái hệ thống lên LED 7 đoạn.

## 🚀 Kết quả thực nghiệm
* **Mô phỏng (ModelSim)**: Toàn bộ thiết kế đạt độ chính xác cao về mặt chức năng ở mức RTL, các dạng sóng xuất ra đúng chu kỳ và biên độ thiết kế.
<img width="975" height="217" alt="image" src="https://github.com/user-attachments/assets/30f57c80-2dd4-4350-a5b2-9d555e5fd4ac" />
<img width="696" height="216" alt="image" src="https://github.com/user-attachments/assets/5f43e508-e775-485b-bd6c-ea8a37f1c1e4" />
<img width="822" height="223" alt="image" src="https://github.com/user-attachments/assets/d0a62bcc-3ff5-4d52-9c27-393a33a3b3a0" />
<img width="709" height="196" alt="image" src="https://github.com/user-attachments/assets/ec86cff5-ebc9-4e0e-ba48-053e697e99cf" />


* **Triển khai thực tế (FPGA)**: Hệ thống được tổng hợp thành công trên phần mềm Quartus Prime, đáp ứng hoàn hảo các ràng buộc về mặt định thời (Timing) ở tần số 50MHz.

  <img width="451" height="321" alt="image" src="https://github.com/user-attachments/assets/10c7b678-e689-4c98-ba5b-1c5d6b811776" />
  <img width="422" height="257" alt="image" src="https://github.com/user-attachments/assets/5b53dd9e-4788-4030-89ca-1cded4a583fc" />
  <img width="619" height="472" alt="image" src="https://github.com/user-attachments/assets/ce0865a9-a19a-4028-b71f-95535fda939d" />
  <img width="630" height="517" alt="image" src="https://github.com/user-attachments/assets/5b5c5866-6c50-4cf2-8643-4e17d0e353d3" />
  <img width="588" height="494" alt="image" src="https://github.com/user-attachments/assets/a3be0dd7-bab2-4360-a94b-55c976b35710" />




* **Kiểm tra trên Oscilloscope**: Đo kiểm thực tế tín hiệu đầu ra bằng cáp chuyển đổi từ jack 3.5mm sang BNC kết nối với dao động ký. Dạng sóng hiển thị mịn, biên độ ổn định, sai số tần số thực tế rất nhỏ (< 2%), chứng minh tính khả thi và độ tin cậy của thuật toán thiết kế.
