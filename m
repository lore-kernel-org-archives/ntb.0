Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132143;
	b=v9GEwpqY+N16SaEv0PCmjZb1g8bZggsAh5swjnYyOTSHRGt6ZcJD9pI37RZNeU+UYI8t
	 Y+w55TPZz8MLCCh8anRidlnBUeIG+I8HBcOUdrGHO5tc7Cjdm+USOnYGrrvRRYc2VHfvO
	 +yKENmIwZTLlUhvf+HZZ/CMlUjpv1h/r2HiwjJjsXxDQZstkU7Jiz/RLYnTQdim80wU3t
	 pFzBcLtvFEPhNHrCSZOBa8VEu6rq0fqwPJMbqXOkijQZn+S8LADrzbWwYE6mWtc6kqcm2
	 9NISLnT4nu+h/ArFafRgRH88UUuFn5sykv5gTKSIs4goCobv70xC7ft4oJqdoThwSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
	b=jJB1gi/oQZ03x/rvWT+LngUArFOUtzsmu0PHYbU2Vb3acLG1xmvm7o/00iPizyDDIPB3
	 tzAzDM5U8xtMQMVcZI2GMZ8l3NmNz2LkOGsKHQ/n966QvoDx7hqpycz8IjWF7h6OVzjaT
	 COEyeln8SBGKUgKfMXRhY4ZDX6u1vIY6rS+mxKCbgDYHCyzHmPLelLlxo00PoQo4aBvw9
	 JycMogyCz7kcwxjK2iM7K+rZfG5wg5NborQL5C5JG+MFDdUdEqQk9R027FzxayDLRh6v5
	 opiRB6gyqNzF+fp9Xx59yIb3tMoPCmvbLaIi70FFMPoZbgGneIBbGrfDG7CwDq+q3pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="INq/izjP";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA53606A320
	for <ntb@lists.linux.dev>; Thu, 24 Dec 2026 17:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INq/izjP
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f154008758so272421f8f.0
        for <ntb@lists.linux.dev>; Thu, 24 Dec 2026 09:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132142; x=1798736942; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
        b=INq/izjPSDkgxYZcshBtBtmBxvWfeL4BPxhMf+qE9kD99cClNhnT8vexnk+RhiP41B
         gjcFNxq5zTZ9VhV5xjAsufbK28S+5pM8UqWsZdsEULd9yZk72P6Zn9/br/hON7i0oOET
         xj4SIS3TBqFjWMPjev4M9ZZ+JkrBfQptE/9w3yFkYhjRY6pwAT5DESmot8t4WtaaTXep
         azJ6l/LGFd073n5kX905/EVVwEwjKPohJ9CLMFRYQwEQSGWCQVtdSHQbQhxh9K/jPNoc
         KuXbQIc/E+VwsJ0ZeDa7sH/kgjvQOzL744ILgmCZkobbzsC6wRATXddrciNiD0p7xeDa
         jj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132142; x=1798736942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
        b=MoXad4ycveb7XZ91hDyL+qToHzUag1X1GpMe0h54a4RxktCmyel7YI54FT1kvl6NSX
         YvNvqbf48MRFk9as7U5Wpb6Ud7N/c6ucdCA+IRGQRHyMTHd5yxIdELrJ17POXmMz3pD1
         5CHV6fQwb+QXneVQ6EXdkb/Isvs8AxNznmd+ft2qcc2Yml0cK12KDmbC4dv1tIuZhVyW
         du7Zayc8J5gW3UGaWaq24uR22kJQp0ul6FCmOJEwH+lg+H8TDRDgaxyDjqsIyok1DKpv
         t1ALCeqJCWQQj0pB6v5HQ2R42xtyUJy4cmfdg6bB1Dz7+eykm42i7qmOfgw4ietA5C9v
         pc8w==
X-Forwarded-Encrypted: i=1; AL+hErHzhBaUm7GcG6wIctZeJgRV8C8gjv2ca/7UmQrdZoPpzmPAQ11npVrabIvAKUB+GHndiF8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHMTsLsNRg09DBjiry5mztP1FVg7A9fKVP6MnELbRv05RbbQXio
	FVl5nUJdUnDhDohkue7ZNl85W5Fbmp5PxmtpmyAekzT4nrfdJIcOfY1a
X-Gm-Gg: AZFdTZfyGDfVLSNx87po7R4qJqX4sqpzM0H8spmRrLddVvVyJx1U2AHsV8jkkdfXxec
	S6uoOkjRiO/Ny4rwr00zsc3nC4vtfLocBN/JwhYVb6EUU6lcywGhvn6AtY3ebQQpTPMkb+sGy1D
	yDe8wbrKWKtgb8Equb7eP7SmuD7HtKiraV6QSWy12hzzTnabq3l8KKGcyCcPQswaxFCo+oNZuLy
	nLKYMt62/dHOz0gYHz1LOYe7kBToTR8Y49uL6X5sBpHVdivnC87ppGT2hdfUSqeC52xNIuLrIJr
	1YNKGEja0DWkj6cixdDKBCEPQhIEwJkwGXppedSSKO4n0WIa2gSDNUG63AU9pGH3sNmsf3h5aFI
	R/ucexUjhOfZcD6ZaChi7EklumT6cSn8TJ9OfvBaAzanFy9QwVg0lWhRNJsHvC+Q3wcJqrjq10l
	SLVVAYvFjAeTQkZ8XUC+O2qYmKhV6NVCvdoaouaxfy088xJ5p18zdgitNs14MBegRYWXePM8b1J
	+1nMrohHMddOB8h6RPJ+CSty4sDEOjXPnmhmXHZ2Rj5ppxR6UQu+0KjV4uWCF/Yf632oXGni6wZ
	rICiK+PVQfgFIm66yRx4Rso2usGzFLvteagA5nndyuSIn4ldK9CLxKsfu98GtTyp76KtsIB2SH8
	G2VyWrarkvOYfVq2+NT1n0uMzbU3XM36ccSsLigrxScAEvEvuuBQWusd4elKc89hL2zDhKBPFBq
	cub4htrRA8mWpUVO3FYNawBUMNhrtX7ioG8CK+D0WQnwY5/0kP5w3d97U=
X-Received: by 2002:a5d:5d10:0:b0:4f1:5659:e75f with SMTP id ffacd0b85a97d-4f15659e93amr962190f8f.15.1798132141767;
        Thu, 24 Dec 2026 09:09:01 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm16633118f8f.51.2026.12.24.09.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:09:01 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Koichiro Den <den@valinux.co.jp>
Cc: Dave Jiang <dave.jiang@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Allen Hubbe <allenbh@gmail.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Thu, 24 Dec 2026 20:08:45 +0300
Message-Id: <20261224170845.37113-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axolpjkthP4dLwJH@z790sl>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com> <axa_BkalxhmrR1nb@z790sl> <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com> <aximxIOHIYGYMAWw@z790sl> <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com> <20261209175253.12896-1-kaynak.oguzhan0@gmail.com> <axolpjkthP4dLwJH@z790sl>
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

On Thu, Dec 10, 2026 at 02:16:35PM +0900, Koichiro Den wrote:
> If you have the bandwidth, another option would be for you to pick up
> the v4 series and post a v5 with the read-back changes and your fix
> folded in.
> What do you think? I'd be happy to help review v5 in that case.

Hi Koichiro,

Thanks for the offer. I wanted to see if v2 of the read-back series [1]
would get any review comments before answering.

All v4 patches already have Reviewed-by tags, so I'd prefer to keep the
series as it is. That way it can be picked up without waiting for my
changes. The read-back series and the remote_rx_info fix can go on top
of it separately.

I've just posted the remote_rx_info fix as a separate patch on top of
v4 [2]. In v3 of the read-back series I'll also address the sashiko-bot
comments that apply.

Jon, Dave, Allen: if you would rather have everything in one series, I
can prepare a v5, keeping Koichiro's authorship and the existing tags.

Koichiro, thanks also for offering to review. That would help a lot
either way.

Best regards,
Oguzhan

[1] https://lore.kernel.org/r/20261210031104.2544-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/r/20261224170614.35695-1-kaynak.oguzhan0@gmail.com/
