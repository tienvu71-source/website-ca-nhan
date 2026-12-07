# website-ca-nhan

Blog cá nhân thương hiệu bất động sản, dựng bằng Astro (tĩnh), nội dung tiếng Việt.

## Lệnh thường dùng

- `npm run dev`: chạy local (http://localhost:4321)
- `npm run build`: build ra `dist/`, chạy trước khi commit
- `npm run format`: định dạng bằng Prettier
- `scripts/dev-env.sh`: bật Docker và kiểm tra môi trường

## Cấu trúc

- `src/config.ts`: thông tin thương hiệu (tên, liên hệ, tên miền)
- `src/content/blog/*.md`: bài viết (frontmatter: title, description, date, category, draft)
- `src/pages/`, `src/layouts/`, `src/components/`, `src/styles/global.css`

## Quy tắc

- Viết nội dung bằng tiếng Việt, không bịa số liệu, pháp lý hoặc thành tích.
- Không commit `.env`, token hay khóa API.
- Chạy `npm run build` và sửa lỗi trước khi báo hoàn tất.
- Triển khai: Vercel (kết nối GitHub). Chỉ deploy khi người dùng đồng ý.
