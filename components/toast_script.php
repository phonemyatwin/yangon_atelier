<!-- Success pop-up like a toaster-->
<?php if (!empty($success)): ?>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            showToast(<?= json_encode($success); ?>, 'success');
        });
    </script>
<?php endif; ?>

<?php if (isset($_SESSION['success'])): ?>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            showToast(<?= json_encode($_SESSION['success']); ?>, 'success');
        })
    </script>
    <?php unset($_SESSION['success']); ?>
<?php endif; ?>

<!-- Errors pop-up like a toaster -->
<?php if (!empty($errors)): ?>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            <?php foreach ($errors as $error): ?>
                showToast(<?= json_encode($error); ?>, 'error');
            <?php endforeach; ?>
        });
    </script>
<?php endif; ?>

<?php if (isset($_SESSION['error'])): ?>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            showToast(<?= json_encode($_SESSION['error']); ?>, 'error');
        })
    </script>
    <?php unset($_SESSION['error']); ?>
<?php endif; ?>