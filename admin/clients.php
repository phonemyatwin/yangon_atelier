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
    $where = "WHERE name LIKE :search_name OR email LIKE :search_email OR phone LIKE :search_phone";
    $params = [
        ":search_name" => "%$search%",
        ":search_email" => "%$search%",
        ":search_phone" => "%$search%",
    ];
}

$users = [];
$error = "";
try {
    $sql = "SELECT * FROM users $where";
    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    $users = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log('Users fetch error: ' . $e->getMessage() . "\n", 3, __DIR__ . '/../error.log');
    $error = 'Unable to retrieve users. Please try again later.';
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Client Accounts | Yangon Atelier Admin</title>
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
                            <span class="text-[#362F2A] font-medium">Clients</span>
                        </div>
                        <h2 class="font-serif text-2xl sm:text-3xl font-medium text-[#362F2A]">Registered Accounts</h2>
                    </div>
                    
                </div>

                <!-- Table Card in Raw Linen (#F6F3EE) -->
                <div class="bg-[#F6F3EE] rounded-3xl border border-[#C9C0B3] overflow-hidden shadow-xs">
                    <div class="p-5 border-b border-[#C9C0B3] flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                        <div class="text-xs text-[#6E6359]">
                            Showing <strong><?= count($users); ?></strong> registered account<?= count($users) === 1 ? '' : 's'; ?>
                        </div>
                        <div class="relative sm:w-64">
                            <i class="ri-search-line absolute left-3 top-1/2 -translate-y-1/2 text-[#6E6359] text-xs"></i>
                            <form action="" method="get">
                                <input type="search" name="search" value="<?= htmlspecialchars($search); ?>" placeholder="Search by name, email, or phone" class="w-full pl-8 pr-3 py-1.5 bg-[#EDE8E0] border border-[#C9C0B3] rounded-lg text-xs text-[#362F2A] placeholder-[#6E6359] focus:outline-none focus:ring-1 focus:ring-[#8A5A44]">
                            </form>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse text-xs">
                            <thead>
                                <tr class="bg-[#DFD8CD] border-b border-[#C9C0B3] text-[#362F2A] uppercase tracking-wider font-semibold">
                                    <th class="py-3.5 px-6">ID</th>
                                    <th class="py-3.5 px-6">Client Profile</th>
                                    <th class="py-3.5 px-6">Email Address</th>
                                    <th class="py-3.5 px-6 text-right">Phone Number</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-[#C9C0B3] text-[#6E6359] font-medium">

                                <?php if (!empty($users)): ?>
                                    <?php foreach ($users as $user): ?>

                                        <tr class="hover:bg-[#DFD8CD]/40 transition-colors">
                                            <td class="py-4 px-6 text-[#6E6359]">#<?= (int)$user['id']; ?></td>
                                            <td class="py-4 px-6">
                                                <div class="flex items-center gap-3">
                                                    <span class="w-9 h-9 rounded-full bg-[#DFD8CD] text-[#8A5A44] flex items-center justify-center font-serif text-xs font-semibold">
                                                        <?= htmlspecialchars(get_initial_name($user['name'])); ?>
                                                    </span>
                                                    <div>
                                                        <span class="font-semibold text-[#362F2A] block text-sm"><?= htmlspecialchars($user['name']); ?></span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="py-4 px-6">
                                                <?php if (!empty($user['email'])): ?>
                                                    <a href="mailto:<?= htmlspecialchars($user['email']); ?>" class="group inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-[#EDE8E0]/70 hover:bg-[#DFD8CD]/70 border border-[#C9C0B3]/60 hover:border-[#8A5A44]/40 text-[#6E6359] hover:text-[#362F2A] font-mono text-[11px] font-normal transition-all">
                                                        <i class="ri-mail-line text-[#8A5A44]/80 group-hover:text-[#8A5A44] transition-colors"></i>
                                                        <span><?= htmlspecialchars($user['email']); ?></span>
                                                    </a>
                                                <?php else: ?>
                                                    <span class="text-[#8C7D6B]">—</span>
                                                <?php endif; ?>
                                            </td>
                                            <td class="py-4 px-6 text-right">
                                                <?php if (!empty($user['phone'])): ?>
                                                    <a href="tel:<?= htmlspecialchars($user['phone']); ?>" class="group inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-[#EDE8E0]/70 hover:bg-[#DFD8CD]/70 border border-[#C9C0B3]/60 hover:border-[#8A5A44]/40 text-[#6E6359] hover:text-[#362F2A] font-mono text-[11px] font-normal transition-all">
                                                        <i class="ri-phone-line text-[#8A5A44]/80 group-hover:text-[#8A5A44] transition-colors"></i>
                                                        <span><?= htmlspecialchars($user['phone']); ?></span>
                                                    </a>
                                                <?php else: ?>
                                                    <span class="text-[#8C7D6B]">—</span>
                                                <?php endif; ?>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                <?php else: ?>
                                    <tr>
                                        <td colspan="4" class="py-12 text-center text-[#6E6359]">
                                            <i class="ri-shield-user-line text-3xl mb-2 block text-[#C9C0B3]"></i>
                                            <p class="font-medium text-sm text-[#362F2A]">No client accounts found</p>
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