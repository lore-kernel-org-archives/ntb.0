Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187476;
	b=BQ16TzIHhcwlyDSOxCm4VAiMeEGrVPBH4bydL9+2uPrbPwgvmRhRls7JRY6oMr1prFl7
	 qrN9YCIFuzOrBfMpeGG1wO+uajgWNdY6zrbXj77gsbliwuiMEX1Z+fYtV+xjQ2eM9lk9e
	 OOwePvIEqjf3NUwczkBBY8Rlk+bh8yPnWsESlY0QV2Ar0d7mBW8/6GJJO0hfeN7OvLhv5
	 pF2BFwhaw2kizB4r0SC2bkjUoba1bXx4PJvfkxEWs8yg4KfNNcPBrtJhavylz/zFV+NYx
	 CyFLiK+83eXS914awqMckvF7TYu7vP0mUOp82zgGP1vYvEziV5wdrplaA3qwXIFM8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
	b=jbalzRRYeecKwpVSyLH/ZmQKUsfdqG/NL2/agE/Eoo+3Xqpk/xnHbWEQ3biVnfyve6hG
	 Xgb57jFyyigP/RiXVipUsTbkKNCvzolV1PbKfY4CphKakqi2kcATNdqp9KvhLqq0tinYZ
	 gQWcA3ifeEMxEtE6kv3e+aMi/pWUdoyO1f93jbyIebo1JQesnla/PANrRRRFzKeGINDzY
	 5Jfd5qJWYc+V71pn7+khE+cdjHUq0ElU3y4gJjzXrltQzHdq8Cb9aYh1G48YDyeX5J+ig
	 7k5TPsv5cY9f5fImHmTUkaf6EppzVDOuyF3E8foF1wkqsaI9BWYgKTNmLhf4l3Z5PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok5ecZ57;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E3A606A329
	for <ntb@lists.linux.dev>; Sun, 13 Dec 2026 18:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok5ecZ57
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so15039055e9.1
        for <ntb@lists.linux.dev>; Sun, 13 Dec 2026 10:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187474; x=1797792274; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=Ok5ecZ573hsq5rLRMwgt8VCFH8YP3VefqBM/vJ8nfx/1H7RCvlAG/vP0OeVPSVutRj
         31pcIA5eS1wTKyRYsaDppgWlM5ItPcb8XlPWiVLOwiWu9zLdR243kQDQXq0N/3+SLiPA
         Sads9RkjudAxfgotdBHqCFpX/NcMSkVUkVq8gHwLspflNL7K37pdGkgpvI++0X2vBjCE
         pHO3GipTUdOhC4G6IoJMZu1zPHENsk8te60J7oDVpYex7pjZr+GewZKLtbRdnh3aq0K0
         ZVYp3+nimDg3hFnZttiKtU1xIXPz5DMr4XkwAlCNWdI+/e3til8CivoaBs1KNMXvCdN7
         o7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187474; x=1797792274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=k3QJJGw51hbaG0ncnCIFITeYwwlzx0IM7X2MfaGx1R5A7B1yebyfPYleDU88NSCooC
         8ed5YaO0JKtwsPBe2ZqyIJBd7BO/9FzDjxlDvddN4ubKyyTcdeouw80J3LHNun0dyFtS
         n4NSY450wdzZueYnTTopeZxx3sntACa8lX0spRi2QNFJSvNsBW/KGl3RuRzDFdJKYvQR
         3Ux5eGaeCiMr+RUE6azNLts3tHVFA4wv5gbPAMtSDRI+MJoA2GdmSVBnMPd0e8R7NLNy
         tcvKpBOOxYtIZ83xdf9ZI702Ya3C17OD00bOZrIr4ZIC3aaPZBOLTJ2B/c5h++wHrwlm
         dETw==
X-Forwarded-Encrypted: i=1; AL+hErHhjC1ZoaeAq+5Rks5Espu914q4j47aub2VplngpVQ+NFOt9PtsUBgMZtXjbN+2dqovbfw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8es8nVBEfuxCQRDd5a+k9mB7KdWyLCnrtCUsIZrIFFcG9Ob+M+
	6oaA8PJvpwoeC6kjIvkh5WvDoUC3gZG+fhHhIoSrZPmQYZY5r7EZKIw2
X-Gm-Gg: AZFdTZeuzXePZu6uphaVy8elpUeUhrPr5cvKT757J2ImSL0fDlFo44SulgwTbitXL6f
	JM5Bcsi6vq26XdCsGfVQywF3vO7DwET93J0uyMmELRbGTZzPO8xpBKAmWYuHPmQYmBPO3WCM6ZT
	ng6DOXyZ/0jtGTlbretEMc2hEVlzRfgOUa0TVQufAXeeGZViM5mv1pCOPSSsUbvvRUjHndBRbdC
	IDhFoGGZsLA7sqT2oXPLGFj3AEGa/zAoNr//kNXq9/GjmkOImqa7G1uvOWAFEDswyxRA2a4Un2d
	GHzkJJB51uNFY0siqcpHapOu6+0ydU7Fr/YszcuVux1giiwb7Cj9kE8iardNiHSgESSHFIVT/1Y
	/ig/SK0HWcCSw5XyUhuUjz/hLkhRylkxZ45awo3LgMeTmSNuePYafK8poltTR131bdi9SBYoS9Q
	ft9fiTeBvbZ7JKBoY9ySyD80v/eM5y8AhMZIu+bhh66bX71uJ6AsU9HDxBdKrZvKP+ncbhUR9zQ
	PoOcz6xm/4rfCTkk7fzp0VxYOkZrqdJmhwe3imv0HL5MY1dVA7qb5BMNE4LVudYkEqWxTKZGNsl
	kQOVtrW8TdlgsaCCVQyAsAWy0ml4IwIGysV9dNY9ouNfuwYTu6p+Il3u8h5ybH3EhMxK/w5+sWN
	Qdc27rIXcZTqOj0ZUHVVHjOyHAi2vO/OA5p2IP+br/oaxklIU4HZox1StZyGGixeg1jmKrk4XIk
	nXVH11Pzta76Tx
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr87236975e9.12.1797187474352;
        Sun, 13 Dec 2026 10:44:34 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7ee59b77sm50742905e9.11.2026.12.13.10.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:44:33 -0800 (PST)
From: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>
To: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
Cc: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Koichiro Den <den@valinux.co.jp>,
	Leon Romanovsky <leonro@nvidia.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH 5.10/5.15 0/3] Backport NTB DMA release fix
Date: Sun, 13 Dec 2026 21:44:02 +0300
Message-Id: <20261213184402.254384-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
References: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 05, 2026 at 03:20:30PM +0300, Mikhail Dmitrichenko wrote:
> The fix is needed in 5.10.y and 5.15.y. Include two prerequisites so the
> upstream fix applies without changes.
[...]
> All three commits apply cleanly to v5.10.273 and v5.15.224.
> Build-tested only.

I ran the series on v5.10.276 and v5.15.227 (it applies cleanly there
too). The setup is two x86_64 KVM guests joined by an emulated NTB
device (an out-of-tree QEMU model and driver, ntb_hw_qntb), with KASAN,
DEBUG_VM, DMA_API_DEBUG and DMA_CMA enabled.

To reach the doubled-and-aligned allocation path, the kernels use
CONFIG_CMA_ALIGNMENT=4 (lowered from the default 8, so CMA only
guarantees 64 KiB alignment). The device's second window is 1 MiB with
a 1 MiB translation alignment, so when the 1 MiB buffer is not 1 MiB
aligned, ntb_set_mw() frees it, allocates 2 MiB and aligns inside it.
Each round loads ntb_transport + ntb_netdev on both guests, waits for
carrier and a ping, and unloads, which frees the buffers.

Without the series, both kernels fail on the first free (5.15.227
shown):

  DMA-API: ntb_hw_qntb 0000:00:04.0: device driver tries to free DMA memory it has not allocated [device address=0x000000007bd00000] [size=2097152 bytes]
  WARNING: CPU: 2 PID: 197 at kernel/dma/debug.c:976 check_unmap+0xe13/0x2420
  ...
  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:758!

with __free_pages() <- free_contig_range() <- cma_release() <-
dma_free_contiguous() <- ntb_free_mw(). 5.10.276 shows the same DMA-API
report and VM_BUG_ON_PAGE (mm.h:718). Every guest that unloaded hit it
(5 of 5, over 4 boots).

With the series, every round took the 2 MiB path and freed it with no
DMA-API warning and no page state report, and the CMA usage went back
to its starting value after every unload:

  5.15.227: 20 rounds over 5 boots
  5.10.276: 21 rounds over 15 boots

The emulated driver implements .get_dma_dev (returning &pdev->dev), so
I also ran it with that op removed, which is what the in-tree drivers
on these branches do (ntb_get_dma_dev() falls back to ntb->dev.parent):
13 rounds on 5.15.227 and 10 on 5.10.276, with the same result.

The boots end early because these branches still have pre-existing
ntb_transport teardown races that the series does not touch: mostly a
KASAN use-after-free when the link cleanup work runs after the module
removal freed the context (one of them lands in ntb_free_mw(), on the
unchanged mw->virt_addr check), once a TX completion reading the freed
window. The unpatched kernels crash at the first free before reaching
them.

Tested-by: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>
