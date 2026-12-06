Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549818;
	b=tD1MgNTMYKd9nBGdCECi17hBwJJ97GB7qNfoAqfkpSIyQFMSK3B8TvIwt6EtPtFaQmj3
	 kdYzMZQbq6Hx20IyZ1nzIlmOJT1FVbL0+UoSAyoZo9vHVi7KyGDJbFLESh6VdRw6n8o6Z
	 pXWxTDHeDRwlsfd5dBlU0eCqJ2JMm4HxDQarpJgUddxxkip4iO+10SVAPRmDCptA4W5wp
	 pUSxsfWqgcwsnbyxgUrjCT/MZk0k6qKu2jbKjJDg8lOqfPD7uQUrK1gxxMTgR53teRqIW
	 AUux8I9AxT/XU+2owtutg5O/k1vcn2aSLoLHGk2M5MOHs9CXYBW/NwwmPO7V+3D3svw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
	b=pnHtvsdYjUpPdLbjDcMF6LkOIfcpiiHG7yPcRZf42HtPYwqpYP1moooNfLEX6oxulTtC
	 DznSHV41gqwwL+jlqjp6feIMh1x46p4wAqw5l2RjNiO48nJHZ+Z39Fvib5JJ6DcPQndGk
	 t0pEUw5GkW9svO5P1HbTGNtsnkSl8SRj0Llo0BZcHKSpbxfhwD3AIUmT9pSq43TUx+02/
	 qe4cviauR15KtFCEic9lnAOk81DbZ9uqx5hq3MP/RsJUInqrSmorPfg60/8rmggBBj6aY
	 EoEfbX5HY70nglqKeku8JWQcBgYAVEpgjnGExv+f7UWRH5dTPWORG554jSp1w85Qa2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F57GXgXM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCC1606A31F
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 09:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F57GXgXM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17379245e9.0
        for <ntb@lists.linux.dev>; Sun, 06 Dec 2026 01:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549816; x=1797154616; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
        b=F57GXgXMw9W6rH71AWMacJ1Jq8Jru9J5zyA4m2huav+HjGmiLxskZ5xn3VUnV10Del
         ol1gtbv8E8CJfaXOcma6B9UM3Ucp8InpKODAkZnzQyTp9lZQgK/XVNijCM3CrcfpUT5a
         6DEbJBN8/RLghIWKV/6/xtBOjwUPFRMWHhYajgcLyxeHyEI+j8a+icyaJaXbn5slj6Xd
         IDfUAehNNdyG43Ke5pmO7H65JRdoByuNzUUJkOh4DK0llYs4o4rOS1th59+qrn+vLiAW
         5xWrGr2C+Ip6vcFMTivgIMBS8Fkik6ElXOFCZe47FhfUsRLlHeAsIQNo0uS+k+LeUxMm
         uTRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549816; x=1797154616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6ifwI3EC5o84FUnLVxM8ex/EU2mH9Z+dJhNLkWXtuE=;
        b=O6R7VMmqsN++ig8QovBJr4MdKv5NFXQGNgJne28pSbrJzYKesBs+Ds3hD6ysl0QYdC
         zPcV/Nvz5ZV4+6ZFvDqjlAdpWhH80ItoTFP4IMnE/ViRmgjq8ZegJVRUadbu/7HAKP5R
         V59uCEXKDOtgnk8//kjZES/ffKtJxOzPhMhBx4L27P04kUoQWXTE/qUdtT7QeEKEaJW/
         pskpn3rzeZ/p7VJpRxuRtC4fSs4RNVCdHCJGEj6jU/gV099FwpjUGjtn9p7OYZi2+fd2
         L4x1dGf2kR3erHbl6yswsZBmh5c5c1apGQHxqoeAwZL9/FeLk5Okbdl44TaI2chF9WB+
         UXRw==
X-Forwarded-Encrypted: i=1; AL+hErFhlqkLSP/59BEqtnroKO52FRrBeHAi4l40vz8WE/LuN2WhalWPcVm5JuqiJlXRDK/RsUs=@lists.linux.dev
X-Gm-Message-State: APuU4Z9hX8sImpYpZX8SodnQbQUGB7oFPL7j3VpHxWlW+UJZcasojCW5
	HG6ewg/fLkbjgtSwP0PQro7wwOX5ut2XT9qybVgXoVNAC0JyUM/kWssI
X-Gm-Gg: AZFdTZch3s0JLZI5+LGZzn6DstVKhHTg24j7RtF6l7KEB9iyoiMZ3OJV/ieC2g0rgok
	0m8kD79GUHDZgxvBA4WvqAICstPatpAF+x1VXUWL6QwGv4QHTeFoZu6fnqwXjBRVX1u5VMQc/sK
	moYsml/s6zowqATlqqzW3Xp6geAvaH6G5YRSWkZUrBbTbiSAgvwPXWQVniEKVGxzMOKD4p6ZRQR
	8yDvhvLy6gdaZg+JvjojtWMhIAedc93rM8gaywdUx32E8HStWL8NRUDXZssSqVuazlJk6YRdZk4
	ItccZrRodO6GOnXOkRUr4NX4JRj6bsLbY+BhdsrN0ANK7bOitBz+5OO96NYOMhyekloJfZ4cCsP
	XNbkPttySJmbNlZqMpc5z8rrhCURMAbXG4UYbnrSuum2igoYXQNzTCIq4UyvatfyusxwFhkq7Ls
	SoZp6NUW+gYqKSuVt1pWVVreTzWeL+xBporIefBDEHIUoRiw/Lk7QOemy4YSKL3I/MAoRbFOkND
	51tq0YYHFKzPVzg+xfaxEb1Ja5aYnUJJemzDK/YyqerC8lHBOOLOQyt/9+SIs8XGGxr50auXVdU
	39cofV5dwRed7/Rpr5RmA4pWQUHiUBa5Gg+YKCQJJfDV11lkK7clxScD3pC3u66HxZ7cin5BHvS
	TIr8EHrAKBmroihTLS1nlQ5qCwMohmDPWkMWjUz40UmQXJoTCZLef79psCnQxEMJwOi+Fkrqww6
	M2+2FAXb6Uo25z
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr134696035e9.4.1796549815898;
        Sun, 06 Dec 2026 01:36:55 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm203859125e9.8.2026.12.06.01.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:36:55 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
	Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Sun,  6 Dec 2026 12:36:45 +0300
Message-Id: <20261206093645.95221-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

Sashiko's reviews of this series are right, the one on 3/3 in
particular: skipping the scratchpad clear before the first link-up keeps
values left by an earlier user of the device, e.g. ntb_perf, and a peer
with MSI enabled can then take them as an MSI offset. Please don't test
3/3 as it is.

For a v2 I would:

- 1/3: take the link state check and the link_down_pending update in
  the event callback under a spinlock that link_work also takes, so
  link_work cannot start a setup between the two;
- 2/3: clear our VERSION before retrying, so the retry does not read
  the sizes while the peer is still writing them (a size of 4 GiB or
  more cut by our own clear can still read wrong);
- 3/3: replace it: clear the scratchpads in probe before
  ntb_set_ctx(), and at probe schedule link_work only if the link is
  up, instead of queueing a cleanup for the link-down seen at probe.
  That cleanup came with e26a5843f7f5 ("NTB: Split ntb_hw_intel and
  ntb_transport drivers"), so the Fixes: tag should name that commit.

The case after a real bounce that the review of 2/3 describes stays
open; closing it seems to need the handshake change I asked about in
the cover letter. I will wait for your view on that before sending v2.
