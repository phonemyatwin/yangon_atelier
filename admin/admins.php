<?php
// Initialize session
require_once __DIR__ . '/../components/session_start.php';

// Check session
require_once __DIR__ . '/components/session_check.php';

// Connect database
require_once __DIR__ . '/../components/connection.php';

// Funtions
require_once __DIR__ . '/../components/functions.php';

$where = "";
$params = [];
$search = trim($_GET['search'] ?? "");
if ($search !== "") {
    $where = "WHERE name LIKE :search_name OR email LIKE :search_email";
    $params = [
        ":search_name" => "%$search%",
        ":search_email" => "%$search%",
    ];
}

$admins = [];
$error = "";
try {
    $sql = "SELECT * FROM admins $where";
    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    $admins = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log('Admins fetch error: ' . $e->getMessage() . "\n", 3, __DIR__ . '/../error.log');
    $error = 'Unable to retrieve admins. Please try again later.';
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Accounts | Yangon Atelier Admin</title>
    <link rel="icon" type="image/x-icon" href="../images/favicon/favicon.ico">
    <?php include "components/css.php"; ?>
</head>

<body class="bg-[#EDE8E0] text-[#362F2A] font-sans antialiased selection:bg-[#8A5A44] selection:text-[#F6F3EE]">
    <div class="min-h-screen flex">
        <?php include "components/sidebar.php"; ?>

        <div class="lg:pl-64 flex flex-col flex-1 min-w-0">
            <?php include "components/topbar.php"; ?>

            <main class="flex-1 p-4 sm:p-6 lg:p-8 max-w-7xl w-full mx-auto space-y-6">

                <!-- Page Action Header -->
                <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
                    <div>
                        <div class="flex items-center gap-2 text-xs text-[#6E6359] mb-1">
                            <a href="dashboard.php" class="hover:text-[#362F2A] transition-colors">Dashboard</a>
                            <span>/</span>
                            <span class="text-[#362F2A] font-medium">Admins</span>
                        </div>
                        <h2 class="font-serif text-2xl sm:text-3xl font-medium text-[#362F2A]">Registered Accounts</h2>
                    </div>
                    <a href="admin_create.php" class="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-[#8A5A44] hover:bg-[#704735] text-[#F6F3EE] font-semibold text-xs transition-colors shadow-xs">
                        <i class="ri-user-add-line text-base"></i>
                        <span>Add New Admin</span>
                    </a>
                </div>

                <!-- Table Card in Raw Linen (#F6F3EE) -->
                <div class="bg-[#F6F3EE] rounded-3xl border border-[#C9C0B3] overflow-hidden shadow-xs">
                    <div class="p-5 border-b border-[#C9C0B3] flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                        <div class="text-xs text-[#6E6359]">
                            Showing <strong><?= count($admins); ?></strong> registered account<?= count($admins) === 1 ? '' : 's'; ?>
                        </div>
                        <div class="relative sm:w-64">
                            <i class="ri-search-line absolute left-3 top-1/2 -translate-y-1/2 text-[#6E6359] text-xs"></i>
                            <form action="" method="get">
                                <input type="search" name="search" value="<?= htmlspecialchars($search); ?>" placeholder="Search by name or email" class="w-full pl-8 pr-3 py-1.5 bg-[#EDE8E0] border border-[#C9C0B3] rounded-lg text-xs text-[#362F2A] placeholder-[#6E6359] focus:outline-none focus:ring-1 focus:ring-[#8A5A44]">
                            </form>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse text-xs">
                            <thead>
                                <tr class="bg-[#DFD8CD] border-b border-[#C9C0B3] text-[#362F2A] uppercase tracking-wider font-semibold">
                                    <th class="py-3.5 px-6">ID</th>
                                    <th class="py-3.5 px-6">Admin Profile</th>
                                    <th class="py-3.5 px-6">Email Address</th>
                                    <th class="py-3.5 px-6">Account Status</th>
                                    <th class="py-3.5 px-6 text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-[#C9C0B3] text-[#6E6359] font-medium">

                                <?php if (!empty($admins)): ?>
                                    <?php foreach ($admins as $admin): ?>

                                        <tr class="hover:bg-[#DFD8CD]/40 transition-colors">
                                            <td class="py-4 px-6 text-[#6E6359]">#<?= (int)$admin['id']; ?></td>
                                            <td class="py-4 px-6">
                                                <div class="flex items-center gap-3">
                                                    <span class="w-9 h-9 rounded-full bg-[#DFD8CD] text-[#8A5A44] flex items-center justify-center font-serif text-xs font-semibold">
                                                        <?= htmlspecialchars(get_initial_name($admin['name'])); ?>
                                                    </span>
                                                    <div>
                                                        <span class="font-semibold text-[#362F2A] block text-sm"><?= htmlspecialchars($admin['name']); ?></span>
                                                        <span class="text-[10px] text-[#8A5A44] font-semibold uppercase tracking-wider"><?= htmlspecialchars($admin['role']); ?></span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="py-4 px-6">
                                                <?php if (!empty($admin['email'])): ?>
                                                    <a href="mailto:<?= htmlspecialchars($admin['email']); ?>" class="group inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-[#EDE8E0]/70 hover:bg-[#DFD8CD]/70 border border-[#C9C0B3]/60 hover:border-[#8A5A44]/40 text-[#6E6359] hover:text-[#362F2A] font-mono text-[11px] font-normal transition-all">
                                                        <i class="ri-mail-line text-[#8A5A44]/80 group-hover:text-[#8A5A44] transition-colors"></i>
                                                        <span><?= htmlspecialchars($admin['email']); ?></span>
                                                    </a>
                                                <?php else: ?>
                                                    <span class="text-[#8C7D6B]">—</span>
                                                <?php endif; ?>
                                            </td>
                                            <td class="py-4 px-6">
                                                <?php if ((int)$_SESSION['admin']['id'] === (int)$admin['id']): ?>
                                                    <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-[#3F624D] bg-[#DCE5DF] border border-[#C6D6CB]">
                                                        <span class="w-1.5 h-1.5 rounded-full bg-[#3F624D] animate-pulse"></span>
                                                        You (Active)
                                                    </span>
                                                <?php elseif (!empty($admin['last_activity']) && strtotime($admin['last_activity']) > (time() - (60 * 5))): ?>
                                                    <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-[#3F624D] bg-[#DCE5DF] border border-[#C6D6CB]">
                                                        <span class="w-1.5 h-1.5 rounded-full bg-[#3F624D] animate-pulse"></span>
                                                        Active
                                                    </span>
                                                <?php else: ?>
                                                    <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-[11px] font-semibold text-[#6E6359] bg-[#EDE8E0] border border-[#C9C0B3]">
                                                        <span class="w-1.5 h-1.5 rounded-full bg-[#8C7D6B]"></span>
                                                        Offline
                                                    </span>
                                                <?php endif; ?>
                                            </td>
                                            <td class="py-4 px-6 text-right">
                                                <?php if ((int)$_SESSION['admin']['id'] === (int)$admin['id']): ?>
                                                    <div class="inline-flex items-center gap-2">
                                                        <a href="admin_update.php?id=<?= (int)$admin['id']; ?>" class="px-2.5 py-1 rounded-lg border border-[#C9C0B3] bg-[#DFD8CD] hover:bg-[#D5CDC1] text-[#8A5A44] font-semibold transition-colors flex items-center gap-1">
                                                            <i class="ri-pencil-line"></i> Edit
                                                        </a>
                                                        <a href="admin_delete.php?id=<?= (int)$admin['id']; ?>" class="px-2.5 py-1 rounded-lg border border-[#DFC8C8] bg-[#EFE0E0] hover:bg-[#E5D0D0] text-[#8C3B3B] font-semibold transition-colors flex items-center gap-1">
                                                            <i class="ri-delete-bin-line"></i> Delete
                                                        </a>
                                                    </div>
                                                <?php else: ?>
                                                    <span class="inline-flex items-center gap-1 text-xs text-[#6E6359] italic">
                                                        <i class="ri-lock-line text-xs"></i> View only
                                                    </span>
                                                <?php endif; ?>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                <?php else: ?>
                                    <tr>
                                        <td colspan="5" class="py-12 text-center text-[#6E6359]">
                                            <i class="ri-shield-user-line text-3xl mb-2 block text-[#C9C0B3]"></i>
                                            <p class="font-medium text-sm text-[#362F2A]">No administrator accounts found</p>
                                            <a href="admin_create.php" class="inline-block mt-2 text-[#8A5A44] hover:underline font-semibold">Register your first admin &rarr;</a>
                                        </td>
                                    </tr>
                                <?php endif; ?>

                            </tbody>
                        </table>
                    </div>
                </div>

            </main>

            <?php include "components/footer.php"; ?>
        </div>
    </div>

    <script src="js/script.js"></script>
    <script src="../js/script.js"></script>
    <?php if (isset($_SESSION['success'])): ?>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                showToast(<?= json_encode($_SESSION['success']); ?>, 'success');
            });
        </script>
        <?php unset($_SESSION['success']); ?>
    <?php endif; ?>
    <?php if (isset($_SESSION['error'])): ?>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                showToast(<?= json_encode($_SESSION['error']); ?>, 'error');
            });
        </script>
        <?php unset($_SESSION['error']); ?>
    <?php endif; ?>
    <?php if (!empty($error)): ?>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                showToast(<?= json_encode($error); ?>, 'error');
            });
        </script>
    <?php endif; ?>
</body>

</html>