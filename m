Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541312;
	b=4X7PfSak+ilFcejb0kgKJVfNxHdcF3yUcBVeG/K4VichnGx6Z0TMsLQvzodlZ/Ph8n1W
	 Aoi4umKeriGYsBTi5vzUh3Y8itFiB/W2/wfiRvD0ilQLDu6rUPq0IeWrGSFZkwsMAtxQ/
	 Qlo5zXEGHhx9OfsUZhKfO5V0goGkfb21GSqfvmUITDxWTvzU7AHBxA1cnRmdIdShoH9g8
	 1+goSl0ZuLC/QGk3hRuAPXJUvgtifZt5ritzfyl3sBl8k3/nYgEfkfbhDYrd82gC80MFh
	 87tROnIk6O/x+1/U+xNH7l/Vg75Bu+KHo+WB7Rog/eoROw0GRoVF4xnTN1GS0vmwk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
	b=fiKYkYDH0JgAlIzpONGOYylPzxLoxFQE0WjYmdEKPw/JNeDivwRMYTBHaYd5Mv2SNgD8
	 slw0VF9mUHRfz0K54qXTVzOoZI8uM1Fg/JUVUfj/lk/GolKzZKnYZJnmcSG0E8C/Shk3D
	 6lxpFceX1fqjnyTeaD70ntfiDCupl+Jel9ipfpuL2HM1qlkP1vRW4KO8BPF0CbTIQhSL0
	 zOLjZqgNQu+GrVgdMgvLRKilzPYPsjb5f4hKrygLqLhKbzEyi2NQ8v0/CqGuYsgD9VVts
	 sL32V7ot13o6c5XAZtD+6pdc1bNSVelVvWqkKbUy3ovCFx/IluADEREj/o65P2U0+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJqY49qt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A115606A31F
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A115606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJqY49qt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so16957805e9.0
        for <ntb@lists.linux.dev>; Sat, 05 Dec 2026 23:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541310; x=1797146110; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
        b=zJqY49qth7TZPJ0zsCWr6Qle3gD1W/5d7tkAJ/fn9k0ddImtx/ddYek/Lm7uwTOZo/
         yZIslzLaDRPdIQXbBtc+fpb+6TeMLH1rHhYExOZrOvlMhpMi5f5wLKolkUvoaxl+MmLo
         XSMVTvfmmoxOonGKWTt4TbLjtHFYLVdU7ylHJ2x/zgEs4GnOaMhiLWh3suhZgtQadsMr
         Za3iKZ7j3zfr01Abk6b/hA4lmf6uDwHVcnf1Ro4AIRYRJxQ3KpsVIGitXzz5h2zqTyBa
         ozC3IlwijJh7zkhsvLoiszhcGAkBCviL0AZLg9emOIFxSzKSsCQa5a7dWIk0t0OphisE
         qnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541310; x=1797146110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=krkPukOkgNaN4F60op3UfTa4DX7y0CgkTDlTQgV4Oyo=;
        b=Tx3/DQ4Zux5jjt+F7PTKITFGp+xyQ5lVjANgXA1Kn1uXvKFueEHL7vvAONxgGQuj9g
         /ToGT6Eo+hvzFMUWYf0aLBgwBrZx2HBxCUy70QSG5SdZKtfNDsJGo6kYbzjB73ZetCsr
         F53hnZlv+o5rc/38/c32Fra91G2t/zDAISSklGiIWpgtH2wXmZeIUhipytlIHhbBAWG5
         l5mfRdBoOwXzpi513iv8msMXCo22n0mhDmBgmTcZooJRXOs/DOYPvKIZ4UJEzjt1BUxT
         LYPj4QcT7eKxl/r8UlJlqmrFFU+zy+7CMWJpBp7z03dArTrvWOAThxrs7CMgjtzWy8i8
         +8kQ==
X-Forwarded-Encrypted: i=1; AL+hErGFsiH816zcoKcZeEC2fUrJv7JygFZFY1HnsU0UqIstJusZJ9a/2Gt9F3UOt4G9vZpqQGA=@lists.linux.dev
X-Gm-Message-State: APuU4Z94PNLfF5rMy8r4WIoP2n3dj9vdCeVQXfguEHbF9mXRCWyMN6PO
	NH75Ajqq0WTxrn0AvI1Gzf1MEK6vty2GE3a6nHook22HW4JRdYF2CYPY
X-Gm-Gg: AZFdTZfErV22QCBgMRIFiT/ZVz1z6jju5dU1+XmDqJwhsfVvCOUjdsyWzlg1PMtqztA
	umKRyBo5v4lL59pM7GDx0L+dofUGva9HDA8K0lh58J+tDj3YLvSRD52yn9xwsdAP2y4uc57c7Xk
	NoBgLWuYH74p6orX7G9MwBWF1aauDB/RsIBOpXD657lTJks+jBtL2DunL9msGFvYVBtfgF9mGIo
	fcduX4Js4vQnQI2W/KQvEqrEaa1uW2JgvPD592FMBDL4FzDmSCyMt+BswOlvtNK3MCRIeRHn8Rg
	o0k0xHog3b4riq37WyS9gVilvYnyj/ksR7iM8WaQys+oGzoJkb+CmepBsbT3OroquwJFnP2Lzqf
	1cwy6b5Ed+f4SfCGuJp92btSjRnIVSzMkFS05k9YJahrROUWx6yDgdc9bUbJoyvYzsdkAf14C38
	vXZnZNwhS0E8yk7xf0F/s5H7/sh3SwULdoAt2q4CTwwMn/9r5jt46VzQwwo8FSa+yGi3SeJDxdA
	y9QlUjcCxuG6za8huiT+jYkmdQ95qzjLmBNc0ijSTw9kkVPjJUxmOlRSdfZ88gnIxUTINb+4nwb
	+3S199roFRcyKjs0OpcNLvQmjOaAH3oZ13GLfouRO2o2HG+OA28PhS2Ci3LIBYkZT3W3b0GR4qr
	/kKWgFz7rLt7nL4gWEtKOFgkXIS6IU+ck1K12zJKg/bW+AdOSluGW1hbEnn+0tyixSlEjwVXCJL
	REyndi8huzEwWM
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr133792125e9.24.1796541309925;
        Sat, 05 Dec 2026 23:15:09 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm109475935e9.4.2026.12.05.23.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:15:09 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	fuyuanli <fuyuanli0722@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	Joey Zhang <joey.zhang@microchip.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: Re: [PATCH v4 00/15] NTB: ntb_transport: Miscellaneous fixes
Date: Sun,  6 Dec 2026 10:15:01 +0300
Message-Id: <20261206071501.10871-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127020533.2481725-1-den@valinux.co.jp>
References: <20261127020533.2481725-1-den@valinux.co.jp>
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

On Fri, Nov 27, 2026 at 11:05:18AM +0900, Koichiro Den wrote:
> This series attempts to fix miscellaneous issues in ntb_transport.

Tested on x86_64/KVM: two guests joined by an emulated NTB device
(qemu-ntb [1]), ntb_netdev over ntb_transport, use_dma=0 and 1,
ntb-next 0aa2e6bc39f1 with KASAN and lockdep.

Without the series I hit (matched to the patches by their changelogs;
the leak and the transport-context use-after-free under patch 15 also
checked with patches 1-14 only):
- patch 1: debugfs "already exists" on rebind
- patch 4: the link_work/link_cleanup deadlock (lockdep + hung task)
- patch 10: KASAN in ntb_transport_rxc_db() during unbind
- patch 13, step 3-(B): KASAN in ntb_qp_link_down_reset()
- patch 15: KASAN in ntb_transport_tx_free_entry() (via the DMA
  completion callback), an RX skb leak (below), and a use-after-free
  of the transport context in ntb_transport_link_cleanup_work()
  during rmmod

The leak: unbinding ntb_transport while ntb_netdev is bound logs
"Freeing item from non-empty rx_pend_q" 100 times per unbind.
ntb_transport_free() frees the queues before ntb_bus_remove() removes
ntb_netdev, and ntb_transport_free_queue() frees the entries but not
the skbs ntb_netdev posted, so ntb_netdev cannot take them back with
ntb_transport_rx_remove(). SUnreclaim on that side went from 39 MB
before the first unbind to 589 MB after 41, about 13 MB per unbind.
With patches 1-14 it still grows (39 MB to 309 MB after 19 unbinds);
with patch 15 it does not. This is not in the patch 15 changelog;
maybe worth a line.

With the series:
- patch 1 test and step 3-(B): pass, 11 of 11 runs for 3-(B)
- unbind under load: 100 rounds with use_dma=0 (SUnreclaim stays
  between 61 and 72 MB), 667 with use_dma=1 (in 10 runs; 3 of them
  stopped early on the link-up race below, 2 on a stall of the test
  script that has since been fixed)
- load/unload churn: 150 rounds with use_dma=0, 100 with use_dma=1
- no KASAN, lockdep or hung task report in any of these runs

While testing I also hit an older race, not caused by this series: the
link sometimes does not come up after both sides load ntb_transport,
when the link cleanup queued at probe time runs after the peer's
link-up. I am handling it separately, details and an RFC in [3].

Tests and the failure reports: [2]

[1] https://github.com/oguzhankynk/qemu-ntb
[2] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
[3] https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/

Tested-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
