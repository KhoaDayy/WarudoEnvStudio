# WarudoEnvStudio

Unity project dùng để sản xuất environment cho Warudo (VTubing) bằng skill + workflow `warudo-env-production`.
Unity **2021.3.45f2**, Built-in Render Pipeline, có Warudo Mod Tool + MCP for Unity.

## Công cụ của dự án
| Thành phần | Vị trí |
|---|---|
| Skill (sổ tay vận hành) | `~/.claude/skills/warudo-env-production/SKILL.md` |
| Spec từng stage + gate | `~/.claude/skills/warudo-env-production/references/stages.md` |
| Rubric reviewer | `.../references/review-rubric.md` |
| Luật mod Warudo | `.../references/warudo-compat.md` |
| Workflow runtime | `~/.claude/workflows/warudo-env-production.js` (lệnh `/warudo-env-production`) |
| Tool Unity editor (`env_harness`) | `Assets/EnvHarness` |
| Script | `.../scripts/assets.py`, `normalize_asset.py`, `state.py` (chạy bằng `python -I`) |
| Job | `EnvJobs/<envName>/` (`state.json`, `art/`, ảnh capture, snapshot) |

Đọc `SKILL.md` trước khi làm bất kỳ stage nào; khi không có workflow runtime thì tự chạy các stage theo thứ tự trong `references/stages.md`.

## Thứ tự stage
preflight → art_direction → asset_research → normalization → blockout → assembly → materials → shaders → lighting → vfx → optimization → export (+ kiểm tra trong Warudo) → report

Xem tiến độ một job: `python -I ~/.claude/skills/warudo-env-production/scripts/state.py EnvJobs/<envName> completed`
Chạy tiếp một job: chạy lại workflow với cùng `envName`. Các stage đã xong trong `state.json` sẽ được bỏ qua; muốn làm lại thì dùng `only`.

## Luật bắt buộc (tóm tắt, bản đầy đủ nằm trong SKILL.md)
- Ưu tiên MCP: Unity qua `unity-mcp` (`env_harness`, `batch_execute`, `manage_*`), Warudo qua `warudo` MCP, Blender chỉ headless hoặc qua `blender` MCP.
- Tại mỗi thời điểm chỉ một agent được sửa scene Unity.
- Chỉ ghi vào `Assets/<envName>`, `Assets/EnvHarness` và `EnvJobs/<envName>`. Không đổi project/quality/player settings nếu chưa hỏi. Chụp `env_harness snapshot` trước mỗi stage.
- Stage chỉ pass khi có ảnh capture từ view rig cố định và reviewer độc lập chấm. Báo "success" không phải là bằng chứng.
- Không dùng mesh do AI sinh (Tripo, Meshy, `generate_3d`).
- Job chỉ xong khi file `.warudo` load được trong Warudo và chụp qua `warudo_capture_viewport`.

## Điều kiện trước khi chạy
- Unity phải mở project này và bridge MCP for Unity phải đang chạy. Nếu không, `unity-mcp` báo ECONNREFUSED: nhắc user mở, đừng tự vòng qua bằng GUI automation.
- Stage export cần Warudo đang chạy và asset "MCP Bridge" (port 5678) có trong scene.
- Tải asset từ Sketchfab cần `SKETCHFAB_API_TOKEN` hoặc addon Blender MCP bản mới. Nếu thiếu thì hỏi user.

## Unity / git
`.gitignore` đã có (Library/, Temp/, Logs/, UserSettings/, …) nhưng project **chưa** `git init`.
