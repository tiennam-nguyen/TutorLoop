# Hướng dẫn sử dụng TutorLoop (Bản thử nghiệm)

TutorLoop giúp giáo viên ghi nhanh quan sát sau buổi học, duyệt lại các đề xuất tách ý để lưu thành lịch sử theo từng học sinh và từng lỗi chung của cả lớp, sau đó ghi nhận biện pháp hỗ trợ và hẹn kiểm tra lại.

Giao diện hiện tại dùng tiếng Anh. Trong tài liệu này, tên nút và tên mục trên màn hình được giữ nguyên (in đậm) để bạn tìm đúng chỗ khi thao tác.

---

## 1. Lưu ý trước khi dùng thử

- **Địa chỉ truy cập:** https://tutorloop-test.indiasouthcentral.cloudapp.azure.com
- **Tài khoản đăng nhập:** Dùng đúng địa chỉ Gmail đã được thêm vào danh sách thử nghiệm. Nếu Google báo không có quyền truy cập, nhắn lại người gửi đường dẫn để thêm email của bạn.
- **Dữ liệu thử nghiệm:** Không nhập họ tên thật hoặc thông tin nhận diện thật của học sinh. Hãy dùng tên giả (ví dụ: *An*, *Bình*, *Học sinh 1*).

---

## 2. Đăng nhập, tạo lớp và thêm học sinh

1. Mở đường dẫn trên và bấm **Continue with Google**.
2. Ở thanh điều hướng trên cùng, bấm **Classes** (nếu chưa có lớp nào, trang chủ sẽ hiện sẵn đường dẫn **Go to classes**).
3. Trong khung **Create a class**:
   - Nhập tên lớp vào **Class name**.
   - Kiểm tra **Timezone** (hệ thống tự lấy theo máy của bạn, ví dụ `Asia/Ho_Chi_Minh` hoặc `Asia/Bangkok`). Mọi mốc giờ ghi chú và lịch kiểm tra lại của lớp đều hiển thị theo múi giờ này.
   - Bấm **Create class**.
4. Bấm vào tên lớp vừa tạo, kéo xuống mục **Students**:
   - Nhập tên học sinh giả vào **Student name** rồi bấm **Add student**.
   - Với học sinh đã thêm, bạn có thể bấm **Rename** để đổi tên hoặc **Archive** nếu học sinh không còn học lớp này. Học sinh đã lưu trữ không biến mất khỏi lịch sử cũ, nhưng sẽ không chọn được cho biện pháp hỗ trợ hay lịch kiểm tra lại mới.

---

## 3. Ghi chú nhanh sau buổi học (`Quick capture`)

Bạn có thể ghi chú ngay ở trang **Home** (chọn đúng lớp ở ô **Class** góc trên bên phải) hoặc trong trang chi tiết của lớp.

1. Trong khung **Quick capture**, viết ngắn gọn điều bạn quan sát vào ô **What did you notice?**. Bạn có thể viết bằng tiếng Việt hoặc tiếng Anh, và có thể gộp quan sát của nhiều học sinh trong cùng một ghi chú.
2. Kiểm tra mốc thời gian ở **Observed at** (mặc định là thời điểm hiện tại theo múi giờ của lớp; có thể sửa lại nếu ghi bù cho buổi trước).
3. Bấm **Save note**.

Ghi chú được lưu ngay vào hệ thống và xuất hiện ở mục **Recent captures** phía dưới *(lưu ý: danh sách này hiển thị các ghi chú gần nhất trong tab trình duyệt hiện tại)* với một trong các trạng thái:

- **Saved · Waiting to structure** hoặc **Saved · Structuring…**: ghi chú đã lưu, hệ thống đang tách thành đề xuất.
- **Proposal ready**: đã tách xong — bấm **Review proposal** để mở màn hình duyệt.
- **Structuring failed**: khâu tách tự động gặp trục trặc (bản ghi chú gốc vẫn được lưu an toàn). Bấm **Retry structuring** ngay trên dòng ghi chú đó để thử lại, không cần nhập lại từ đầu.

---

## 4. Duyệt đề xuất (`Review proposal`)

Hệ thống **không tự thay đổi hồ sơ** khi chưa có xác nhận của bạn.

- Cột trái (**Source note**) hiển thị nguyên văn ghi chú gốc và mốc giờ để bạn đối chiếu.
- Cột phải (**Proposed changes**) liệt kê từng thẻ đề xuất:
  - **Canonical Issue**: vấn đề/lỗi chung của lớp.
  - **Student Issue**: gắn một vấn đề chung cho từng học sinh.
  - **Evidence**: bằng chứng quan sát gắn với học sinh.
  - **Manifestation**: mô tả biểu hiện cụ thể của học sinh với lỗi đó.
  - **State transition**: đề xuất đổi trạng thái tiến bộ của học sinh.
  - **Merge Canonical Issues**: đề xuất gộp hai vấn đề trùng nghĩa.

### Cách chọn trên từng thẻ

Trên mỗi thẻ có ba nút: **Approve** (đồng ý giữ nguyên), **Edit** (sửa nội dung rồi áp dụng), và **Reject** (bỏ qua).

Một vài trường hợp cần chú ý để tránh bấm nhầm hoặc bị khóa nút:

- **Trùng tên hoặc học sinh chưa có trong lớp:** Nếu hệ thống chưa xác định chắc chắn là học sinh nào, hãy chọn đúng người ở ô **Choose student** / **Choose existing student**. Nếu là học sinh mới, bấm **Add student to class** ngay trên thẻ để thêm vào lớp mà không cần rời trang.
- **Vấn đề chung chưa rõ ràng:** Khi thẻ yêu cầu chọn lỗi chung, hãy chọn ở ô **Choose Canonical Issue** trước khi bấm **Approve**.
- **Thẻ phụ thuộc thẻ khác:** Nếu một thẻ cần thẻ đi trước được duyệt (ví dụ tạo vấn đề rồi mới gắn bằng chứng), màn hình sẽ báo *Requires approval of…* và tạm khóa nút duyệt cho tới khi thẻ phụ thuộc được chọn.
- **Đổi trạng thái phải có bằng chứng đi kèm:** Mọi thẻ **State transition** đều gắn với một thẻ **Evidence** tương ứng trong cùng đợt duyệt. Nếu bạn bấm **Reject** ở thẻ **Evidence**, thẻ chuyển trạng thái đi kèm sẽ không áp dụng được; ngược lại, bạn vẫn có thể duyệt **Evidence** và từ chối **State transition** nếu thấy chưa đủ cơ sở đổi trạng thái.

Khi đã chọn xong các thẻ cần xử lý, bấm **Apply reviewed changes**. Dòng xác nhận **Reviewed changes applied.** cho biết thay đổi đã được lưu.

---

## 5. Tra cứu lịch sử theo học sinh và theo lớp

### Xem theo từng học sinh

Từ danh sách **Students** trong trang lớp (hoặc bấm trực tiếp vào tên học sinh ở bất kỳ bảng nào), bạn sẽ thấy:

- Danh sách các vấn đề của học sinh kèm trạng thái hiện tại:
  - **Open**: học sinh vẫn đang gặp vấn đề này.
  - **Improving**: có dấu hiệu tiến bộ.
  - **Resolved for now**: tạm ổn ở thời điểm kiểm tra (nếu các buổi sau lỗi lặp lại, bạn vẫn mở lại trạng thái **Open** được mà không mất lịch sử cũ).
- Mục **Timeline**: tổng hợp toàn bộ bằng chứng, biện pháp hỗ trợ và các lần đổi trạng thái theo thứ tự thời gian. Với các mốc đổi trạng thái được duyệt từ đề xuất, bấm **Supporting evidence** để nhảy thẳng đến bằng chứng tương ứng.

### Xem theo vấn đề chung của lớp (`Class issues`)

1. Trong trang lớp, bấm **Class issues** rồi bấm vào một vấn đề cụ thể.
2. Bảng **Students with this issue** cho thấy những học sinh nào cùng gặp lỗi đó, trạng thái từng em, biểu hiện riêng (**Manifestation**) và bằng chứng (**Evidence**).
3. Nếu cần chỉnh sửa hoặc dọn trùng:
   - Dùng **Edit Canonical Issue** → sửa **Issue label** / **Issue description** → bấm **Save issue**.
   - Nếu hai vấn đề thực chất là một, dùng **Merge Canonical Issues** → chọn vấn đề đích ở **Merge target** → bấm **Merge into selected issue**. Lịch sử học sinh của cả hai vấn đề đều được giữ nguyên.

---

## 6. Ghi biện pháp hỗ trợ và hẹn kiểm tra lại

Ngay trong trang chi tiết của một vấn đề ở mục **Class issues** (khi lớp và vấn đề đang hoạt động và có ít nhất một học sinh gắn với lỗi đó), bạn sẽ thấy hai khung:

### Ghi biện pháp đã thử (`Record intervention`)

1. Nhập điều bạn đã hướng dẫn hoặc bài tập đã giao vào **What did you try?**.
2. Tick chọn các học sinh tham gia ở mục **Students**.
3. Kiểm tra mốc giờ **Occurred at** rồi bấm **Save intervention**.

### Hẹn kiểm tra lại (`Schedule reassessment`)

1. Nhập **Title** (không bắt buộc) và **Notes (optional)** nếu muốn nhắc nội dung bài kiểm tra nhỏ.
2. Tick chọn các học sinh cần kiểm tra lại ở **Students**.
3. Nếu muốn gắn với biện pháp đã làm trước đó, chọn ở ô **Prior intervention** *(chỉ hiển thị những biện pháp trước đó có mặt đầy đủ các học sinh bạn vừa tick)*.
4. Chọn thời hạn ở **Due at** rồi bấm **Schedule reassessment**.

---

## 7. Ghi nhận kết quả kiểm tra lại (`Due` & `Needs results`)

Quay về trang **Home** (bấm chữ **TutorLoop** góc trên bên trái) và chọn đúng lớp:

- Khung **Due** hiển thị các lịch kiểm tra lại đã tới hạn (kèm mục **Prior intervention** để bạn nhớ lại mình đã hỗ trợ gì trước đó).
- Khung **Needs results** hiển thị các lịch đã bắt đầu thực hiện nhưng vẫn còn học sinh chưa có bằng chứng kết quả.

### Cách ghi kết quả

1. Trên thẻ lịch kiểm tra lại, bấm **Record outcome**. Thẻ sẽ chuyển sang **Needs results** và mở khung **Outcome note**.
2. Ghi lại tên từng học sinh và kết quả quan sát trong một ghi chú ở ô **What happened during the reassessment?** → bấm **Save outcome note**.
3. Mở **Review proposal** trong mục **Recent captures** để duyệt các bằng chứng và đề xuất đổi trạng thái như ở Mục 4.
4. Một lịch kiểm tra lại cho nhóm nhiều học sinh chỉ hoàn tất và rời khỏi **Needs results** khi **tất cả** học sinh trong lịch đều đã có bằng chứng mới hoặc được đánh dấu bỏ qua.

### Khi một học sinh trong lịch đã bị lưu trữ (`Archived`)

Nếu một học sinh được bấm **Archive** sau khi lịch kiểm tra lại đã tạo, tên học sinh đó vẫn hiện trong thẻ lịch kèm chữ **Archived** để không làm sai lệch trạng thái của cả nhóm:

- Bấm **Skip target** ngay cạnh tên học sinh đã lưu trữ để bỏ qua riêng học sinh đó (hệ thống tự ghi lý do *Student archived*).
- Các học sinh còn lại vẫn ghi kết quả bình thường qua **Record outcome**.
- Nếu trạng thái lịch vừa thay đổi ở một tab khác trước khi bạn bấm **Skip target**, hệ thống sẽ hiện cảnh báo và tự tải lại danh sách mới để bạn thao tác lại với dữ liệu hiện hành.

---

## 8. Kịch bản dùng thử nhanh (khoảng 10 phút)

Nếu muốn đi trọn một vòng lặp chính của ứng dụng để đánh giá, bạn có thể thử theo 6 bước sau với hai học sinh giả (*An* và *Bình*):

1. Tạo một lớp mới và thêm hai học sinh *An*, *Bình*.
2. Vào **Quick capture**, viết một ghi chú ngắn mô tả cả hai em đều mắc cùng một lỗi (nhưng mức độ khác nhau), rồi bấm **Save note**.
3. Mở **Review proposal**: thử duyệt (**Approve**) một thẻ đúng ý, sửa (**Edit**) một thẻ cho sát thực tế hơn, và từ chối (**Reject**) một thẻ không cần lưu → bấm **Apply reviewed changes**.
4. Mở trang riêng của *An* để kiểm tra bằng chứng và ghi chú gốc; sau đó mở **Class issues** để xem cả hai em xuất hiện trong cùng vấn đề chung.
5. Trong trang vấn đề chung đó, ghi một biện pháp hỗ trợ (**Record intervention**) cho cả hai em, rồi hẹn một lịch kiểm tra lại (**Schedule reassessment**) với giờ **Due at** là thời điểm hiện tại (hoặc sớm hơn vài phút) để lịch hiện ngay ở trang chủ.
6. Quay về **Home**, mở lịch trong mục **Due**, kiểm tra xem biện pháp trước đó có hiện ra không, bấm **Record outcome**, viết kết quả giả định (ví dụ *An* đã tự làm được, *Bình* vẫn cần nhắc), lưu rồi duyệt đề xuất. Sau cùng, mở lại trang của *An* để đối chiếu trạng thái mới và bấm **Supporting evidence** xem liên kết về đúng bằng chứng vừa lưu.

---

## 9. Góp ý sau khi thử nghiệm

Khi gửi phản hồi lại cho nhóm phát triển, bạn chỉ cần ghi ngắn gọn:

- Bước nào thấy nhanh và gọn hơn cách bạn vẫn ghi chú hàng ngày.
- Chỗ nào khiến bạn phải khựng lại vì tên nút khó hiểu, phải lặp lại thao tác, hoặc không rõ điều gì sẽ xảy ra sau khi bấm.
- Mọi lỗi hiển thị, lỗi không lưu được, hoặc đề xuất AI tách sai ý đáng kể (nếu tiện, ghi kèm nội dung ghi chú mẫu bạn đã nhập).
